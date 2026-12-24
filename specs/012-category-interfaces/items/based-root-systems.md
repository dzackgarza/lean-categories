# based-root-systems: Root systems with a chosen simple system
objects: A root system or root datum (root-systems) with a chosen subset Δ = {α_i}, i ∈ I, of roots, linearly independent, such that every root is a nonnegative or a nonpositive integral combination of Δ, and the same for coroots.
morphisms: Morphisms of root systems carrying Δ into Δ'.
kind: chosen
paired-with: root-systems; based-root-systems.forget-base
equality: Roots compared by coordinates in Δ. Two bases of one finite system differ by exactly one Weyl group element.
forgets-to: based-root-systems.forget-base based-root-systems.cartan-matrix
parallel-routes: none

### based-root-systems.forget-base
kind: functor
statement: Forgets Δ. For finite Φ it is surjective on objects and the fibre over Φ is a torsor under W(Φ).
as-functor: Functor to root-systems, faithful; full on isomorphisms only after composing with W.
why: finite: for infinite Φ the systems Δ and -Δ need not be W-conjugate (affine A1)
origin: native
compute: no computation
engines: none
formal: mathlib RootPairing.Base
needs: root-systems.object
test: A2 has 6 bases; not: A2 has exactly one base.
from: none

### based-root-systems.choose-base
kind: constructor
statement: For a finite reduced root system in characteristic 0 and a linear form f with f(α) ≠ 0 for all roots (over an ordered field), the indecomposable positive roots form a base Δ_f; every base arises.
as-functor: Section of based-root-systems.forget-base depending on the chamber of f; a choice, not a functor on root-systems.
why: finite: existence of f and of indecomposable elements; ordered field: positivity
origin: native
compute: finite Φ; discard sums of two positive roots
engines: Oscar: simple_roots (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl); GAP: SimpleSystem (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib RootPairing.nonempty_base
needs: based-root-systems.forget-base
test: f = (3,1) on A1×A1 = {±e1,±e2} gives {e1,e2}; not: f = (1,1) works for {±(e1-e2)}.
from: none

### based-root-systems.cartan-matrix
kind: functor
statement: (Φ,Δ) ↦ (<α_j,α_i^∨>)_{ij}. For reduced finite Φ spanning over characteristic 0 this is an equivalence, on isomorphisms, with Cartan matrices of finite type: a based system is reconstructed as the W-orbit of Δ.
as-functor: Functor to the groupoid of generalized Cartan matrices.
why: finite reduced: for an affine matrix the same Φ has further imaginary roots not in the W-orbit
origin: native
compute: pairings of simple roots and coroots
engines: Sage: sage.combinat.root_system.root_system RootSystem.{cartan_matrix, dynkin_diagram, cartan_type} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.dynkin_diagram (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html); GAP: CartanMatrix (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd); Oscar: cartan_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl)
formal: mathlib RootPairing.Base.cartanMatrix ; new for the equivalence with Cartan matrices
needs: based-root-systems.forget-base cartan-types.generalized-cartan-matrix
test: B2 with α_1 long gives (2,-1;-2,2); not: the matrix depends on the chosen base of B2 beyond relabelling.
from: cap:combinatorics.enumeration-and-structures

### based-root-systems.simple-roots-coroots
kind: map
statement: The families i ↦ α_i ∈ M, i ↦ α_i^∨ ∈ N, bases of the root and coroot lattices.
as-functor: Maps I → M and I → N, natural for based morphisms.
why: none
origin: native
compute: lookup
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{simple_root, simple_roots, simple_coroot, simple_coroots, alpha, alphacheck, a_long_simple_root, simple_roots_tilde, fundamental_weights_from_simple_roots} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.to_simple_root; Oscar: simple_root (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/BasisLieHighestWeight/src/MainAlgorithm.jl), simple_coroot (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl), is_simple_root
formal: mathlib RootPairing.Base.toWeightBasisInt (basis of the root lattice; the coroots by RootPairing.Base.flip)
needs: based-root-systems.cartan-matrix
test: <α_1,α_2^∨> = -1 in A2; not: <α_i,α_i^∨> = 1.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.root_lattice_realizations * combinat.root_system.weight_lattice_realizations * combinat.root_system.root_lattice_realization_algebras * combinat.root_system.type_affine AmbientSpace.{simple_root, simple_coroot, coroot_lattice} combinat.root_system.root_space RootSpace.simple_root combinat.root_system.weight_space WeightSpace.simple_root combinat.root_system.weight_lattice_realizations WeightLatticeRealizations.ParentMethods.simple_root combinat.root_system.ambient_space AmbientSpace.{simple_coroot, coroot_lattice}

### based-root-systems.positive-roots
kind: method
statement: Φ⁺ = Φ ∩ N·Δ; Φ = Φ⁺ ⊔ -Φ⁺; the almost positive roots are Φ⁺ ∪ -Δ; for J ⊆ I the parabolic positive roots are Φ⁺ ∩ N·Δ_J. The sum α ≤ β ⟺ β - α ∈ N·Δ gives the root poset.
as-functor: Functor from based systems to sets, and to posets.
why: finite I: finitely many roots per height
origin: native
compute: finite Φ: generate by reflections, sorted by height; infinite Φ: enumerable by height for finite I
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{positive_roots, negative_roots, almost_positive_roots, almost_positive_roots_decomposition, positive_roots_by_height, positive_roots_parabolic, positive_roots_nonparabolic, nonparabolic_positive_roots, root_poset} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.root_system RootSystem.root_poset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html), sage.combinat.root_system.root_space RootSpaceElement.is_positive_root (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_space.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.is_parabolic_root; Oscar: positive_roots (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl), is_positive_root (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl), negative_roots, number_of_positive_roots; GAP: PositiveRoots (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib RootPairing.Base.IsPos
needs: based-root-systems.simple-roots-coroots
test: B3 has 9 positive roots and 12 almost positive roots; not: the positive roots of A2 are its simple roots.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_* AmbientSpace.{positive_roots, negative_roots} combinat.root_system.ambient_space AmbientSpaceElement.is_positive_root combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{tau_epsilon_operator_on_almost_positive_roots, tau_plus_minus, nonnesting_partition_lattice, generalized_nonnesting_partition_lattice, nonparabolic_positive_root_sum, positive_roots_nonparabolic_sum}

### based-root-systems.height
kind: method
statement: ht(Σ n_i α_i) = Σ n_i, a homomorphism from the root lattice to Z with value 1 on Δ; supports and descents of a weight λ are {i : n_i ≠ 0} and {i : <λ,α_i^∨> < 0}.
as-functor: Natural homomorphism of abelian groups for based morphisms.
why: none
origin: native
compute: coordinates in Δ
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.{height, descents, first_descent, has_descent} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html); Oscar: height (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl)
formal: mathlib RootPairing.Base.height
needs: based-root-systems.simple-roots-coroots
test: the highest root of E8 has height 29; not: height is W-invariant.
from: cap:combinatorics.enumeration-and-structures

### based-root-systems.highest-root
kind: method
statement: An irreducible reduced finite Φ has a unique root θ with θ - β ∈ N·Δ for all roots β, and a unique highest short root; the coroot of the highest short root is the highest coroot.
as-functor: Point of Φ: a map from the terminal set, natural on isomorphisms of irreducible based systems.
why: irreducible: A1×A1 has two maximal roots; finite: affine systems have no highest root
origin: native
compute: raise a simple root by simple reflections
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{highest_root, cohighest_root} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html); Oscar: highest_root (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl)
formal: new
needs: based-root-systems.height
test: in A_n, θ = α_1 + … + α_n; not: θ of B2 is short.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_A AmbientSpace.highest_root

### based-root-systems.fundamental-weights
kind: method
statement: The elements ω_i of M⊗Q with <ω_i,α_j^∨> = δ_ij when coroots of Δ are a basis of N⊗Q; for infinite type they are chosen in an enlarged lattice (affine: ω_i or Λ_i with δ adjoined).
as-functor: Dual basis of the based module of simple coroots, natural for isomorphisms.
why: coroots a basis: in a root datum of gl_n the ω_i are determined only modulo the central characters
origin: native
compute: inverse Cartan matrix
engines: Sage: sage.combinat.root_system.weight_lattice_realizations WeightLatticeRealizations.ParentMethods.{fundamental_weight, fundamental_weights, is_extended} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_lattice_realizations.html), sage.combinat.root_system.weight_space WeightSpace.{fundamental_weight, is_extended, basis_extension} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_space.html); Oscar: fundamental_weight (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl), fundamental_weights
formal: mathlib RootPairing.Base.toCoweightBasis | new its dual basis
needs: root-systems.weight-lattice
test: in A1, ω = α/2; not: ω_1 = α_1 in A2.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_* AmbientSpace.{fundamental_weight, fundamental_weights, is_extended} combinat.root_system.ambient_space AmbientSpace.fundamental_weight

### based-root-systems.weyl-vector
kind: method
statement: ρ = Σ ω_i, equivalently half the sum of positive roots for finite reduced Φ; <ρ,α_i^∨> = 1 for all i; in affine type ρ = classical ρ + h^∨Λ_0.
as-functor: Element of the weight lattice, natural for isomorphisms of based systems.
why: finite: the half-sum exists only for finitely many positive roots
origin: native
compute: sum
engines: Sage: sage.combinat.root_system.weight_lattice_realizations WeightLatticeRealizations.ParentMethods.{rho, rho_classical} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_lattice_realizations.html); Oscar: weyl_vector (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/Surfaces/K3Auto.jl)
formal: lean-categories LeanCategories/Algebra/RootSystemData.lean (the half sum over a given finite set in a real vector space) ; new for the half sum over RootPairing.Base.IsPos, the equality with Σ ω_i, the values 1 on the simple coroots and the affine case
needs: based-root-systems.fundamental-weights based-root-systems.positive-roots
test: for A2, ρ = α_1 + α_2; not: ρ is always in the root lattice (A1).
from: cap:combinatorics.enumeration-and-structures

### based-root-systems.dominance
kind: method
statement: λ is dominant when <λ,α_i^∨> ≥ 0 for all i; dominance order λ ≤ μ ⟺ μ - λ ∈ N·Δ. For finite W every orbit in the weight space over an ordered field has exactly one dominant element; λ⁺ = wλ with the reduced word of the minimal w is returned.
as-functor: Function M/W ≅ dominant chamber, natural for isomorphisms.
why: finite W: for affine W and λ of negative level no dominant element in the orbit; ordered field: signs
origin: native
compute: apply s_i for a descent i until none
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.{is_dominant, is_dominant_weight, is_verma_dominant, to_dominant_chamber, reduced_word, smaller, greater, pred, succ, extraspecial_pair} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html); Oscar: is_dominant (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/BasisLieHighestWeight/src/MainAlgorithm.jl), conjugate_dominant_weight (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/WeightLattice.jl), conjugate_dominant_weight_with_elem
formal: lean-categories LeanCategories/Algebra/IntegralWeightPredicates.lean (the predicate of a dominant integral weight) ; new for the dominance order and the dominant element of an orbit
needs: based-root-systems.fundamental-weights
test: in A1 the dominant element of the orbit of -ω is ω; not: every root is dominant.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.weight_space WeightSpaceElement.{is_dominant, is_dominant_weight} combinat.root_system.root_space RootSpaceElement.{max_coroot_le, max_quantum_element, quantum_root}

### based-root-systems.weight-action
kind: map
statement: The action W × M → M, the dot action w·λ = w(λ+ρ) - ρ, orbits and stabilizers; the stabilizer of a dominant λ is generated by the s_i with <λ,α_i^∨> = 0.
as-functor: Action functors from the one-object category W; the dot action is conjugate to the linear one by translation by ρ.
why: none
origin: native
compute: finite orbits by breadth-first search; stabilizer from the support
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.{weyl_action, dot_action, dot_orbit, orbit, weyl_stabilizer, simple_reflection, simple_reflections} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html); Oscar: weyl_orbit (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/WeylGroup.jl)
formal: mathlib RootPairing.weylGroupRootRep ; new for the dot action and the stabilizers
needs: based-root-systems.dominance based-root-systems.weyl-vector
test: the W-orbit of ω_1 in A3 has 4 elements; not: the dot action fixes 0.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{simple_projection, simple_projections}

### based-root-systems.weyl-dimension-formula
kind: theorem
statement: For finite Φ and λ dominant integral, dim L(λ) = Π_{α∈Φ⁺} <λ+ρ,α^∨>/<ρ,α^∨>, a polynomial in λ with integral values on weights.
as-functor: Function from dominant weights to positive integers.
why: finite: finite product; dominant integral: otherwise the value is not the dimension of a finite-dimensional module
origin: native
compute: rational arithmetic
engines: Sage: sage.combinat.root_system.weight_lattice_realizations WeightLatticeRealizations.ParentMethods.weyl_dimension (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_lattice_realizations.html), sage.combinat.root_system.root_system WeylDim (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html); Oscar: dim_of_simple_module (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/SSLieAlgebraModule.jl); GAP: DimensionOfHighestWeightModule (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd)
formal: new
needs: based-root-systems.weyl-vector lie-modules.simple-highest-weight-module
test: for A2 and λ = ω_1+ω_2 the value is 8; not: for A1 and λ = nω it is n.
from: cap:combinatorics.enumeration-and-structures

### based-root-systems.level-and-classical-projection
kind: map
statement: In affine type the level of λ is <λ,c>, c = Σ a_i^∨ α_i^∨; the classical projection kills δ and forgets α_0; at each level k the finite weight lattice embeds as the weights λ + kΛ_0, where the classical fundamental weights are Λ_i - a_i^∨Λ_0 of level 0; translations t_μ act on level 1 weights by λ ↦ λ + μ modulo δ.
as-functor: Natural homomorphisms of lattices for based affine systems; the embedding is a section of the projection at fixed level.
why: affine type is needed: the marks, the null root and the level exist only when the kernel of A has rank one
origin: native
compute: linear maps
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.{level, to_classical, translation} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.classical, sage.combinat.root_system.weight_lattice_realizations WeightLatticeRealizations.ParentMethods.embed_at_level (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_lattice_realizations.html)
formal: new
needs: cartan-types.affinization based-root-systems.fundamental-weights
test: Λ_0 has level 1 and δ has level 0; not: ρ has level 1 in type A1^(1) (it has level 2).
from: cap:combinatorics.enumeration-and-structures

### based-root-systems.alcove-geometry
kind: method
statement: For an affine system the hyperplanes H_{α,k} cut level one weights into alcoves permuted simply transitively by the affine Weyl group; an alcove walk is a sequence of adjacent alcoves, coded by a word in I, and a sign says whether each crossing is in the positive direction.
as-functor: Functor from words (paths in the Cayley graph of W) to paths of alcoves.
why: none
origin: native
compute: finite words; exact arithmetic
engines: Sage: sage.combinat.root_system.weight_lattice_realizations WeightLatticeRealizations.ParentMethods.{reduced_word_of_alcove_morphism, reduced_word_of_translation, signs_of_alcovewalk, dynkin_diagram_automorphism_of_alcove_morphism} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_lattice_realizations.html)
formal: new
needs: based-root-systems.level-and-classical-projection affine-weyl-groups.translations
test: in A1^(1) translation by α_1 has a reduced word of length 2; not: every word gives a walk without foldings that is of minimal length.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.plot_* combinat.root_system.plot *

### based-root-systems.generalized-associahedron
kind: constructor
statement: The polytope in the dual of the root space whose normal fan is the cluster fan of almost positive roots: x with <x,γ> ≤ a_γ for γ ∈ Φ_{≥-1}; vertices correspond to clusters, finite Φ.
as-functor: Functor on isomorphisms of based finite systems with right-hand side a; the bound a_γ is constant on the orbits of the piecewise-linear involutions τ_+, τ_- on Φ_{≥-1} and Σ_i a_{ij} a_{-α_i} > 0 for all j (Chapoton-Fomin-Zelevinsky).
why: finite: finitely many facets
origin: native
compute: finite types; H-representation
engines: Sage: sage.combinat.root_system.associahedron Associahedron (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/associahedron.html), sage.combinat.root_system.associahedron Associahedron_class_base.{cartan_type, vertices_in_root_space}
formal: new
needs: based-root-systems.positive-roots cluster-algebras.finite-type-classification
test: for A2 it is a pentagon; not: for A3 it has 24 vertices (it has 14).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.associahedron Associahedr*
