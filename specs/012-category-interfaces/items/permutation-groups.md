# permutation-groups: Groups with chosen inclusion in a symmetric group
objects: pairs (S,G) with S a set and G≤Sym(S); equivalently a group with a chosen faithful action on S
morphisms: pairs (f,b) with b: S→S' and f: G→G' such that b(gx)=f(g)b(x); isomorphisms are permutation isomorphisms; homomorphisms of G alone are the morphisms after permutation-groups.forget-to-groups
kind: chosen
paired-with: 013-groups: a faithful action exists for each group (013.cayley-theorem)
equality: subgroups of one Sym(S): equality; permutation-groups.permutation-isomorphism is conjugacy when S=S'; abstract isomorphism is coarser
forgets-to: permutation-groups.forget-to-groups permutation-groups.forget-to-g-sets permutation-groups.domain
parallel-routes: to sets by S and by U(G): two functors permutation-groups.domain permutation-groups.forget-to-groups

### permutation-groups.permutation-group
kind: constructor
statement: G≤Sym(S) given by any subgroup, or by permutations a_i generating it; S need not be finite.
as-functor: object part; fibre over S is Sub(Sym(S)).
why: finite S for the algorithms of this category (computability).
origin: native
compute: finite S; finitary permutations of infinite S reduce to the finite support
engines: GAP: Group, GroupByGenerators (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: PermutationGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: PermutationGroup (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: permutation_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/perm.jl)
formal: mathlib Subgroup.closure
needs: 013.standard-groups 040.subgroup 074.kernel-and-faithful
test: ⟨(123),(12)⟩≤Sym({1,2,3}). not: a nonfaithful action is an object.
from: cat:permutation_groups:PermutationGroups cat:finite_permutation_groups:FinitePermutationGroups m:groups:PermutationGroup m:groups:PermutationGroup_generic m:groups:PermutationGroup_subgroup cap:groups.permutation-group cap:groups.permutation-actions-and-structure

### permutation-groups.forget-to-groups
kind: functor
statement: (S,G)↦G.
as-functor: neither faithful nor full: (id_G,b) with b in the centralizer of G in Sym(S) maps to id_G, and an outer automorphism of S₆ is not induced by a bijection of 6 points.
why: none
origin: native
compute: all
engines: none
formal: mathlib Subgroup.subtype (the inclusion G→Sym(S)) ; new for the category and the functor
needs: permutation-groups.permutation-group 013.group
test: S₃ in degrees 3 and 6 has isomorphic images. not: degree is an invariant of G.
from: m:groups:PermutationGroupMorphism m:groups:PermutationGroupMorphism_from_gap m:groups:PermutationGroupMorphism_id m:groups:PermutationGroupMorphism_im_gens cap:groups.permutation-elements-and-morphisms

### permutation-groups.forget-to-g-sets
kind: functor
statement: (S,G)↦S as a G-set; the total category of actions restricted to faithful ones.
as-functor: fully faithful into the total category of 074.
why: none
origin: native
compute: all
engines: none
formal: new
needs: permutation-groups.permutation-group 074.g-set
test: orbits, blocks, stabilizers of 074 apply. not: quotient G-sets stay faithful.
from: cap:groups.permutation-actions-and-structure

### permutation-groups.domain
kind: functor
statement: (S,G)↦S; degree |S|; moved points supp(G)={x: Gx≠{x}}, fixed points S^G; largest and smallest moved point for a linear order on S.
as-functor: to Set; supp is a functor on isomorphisms.
why: supp(G)≠∅ and finite, S ordered for largest and smallest (truth).
origin: native
compute: finite
engines: GAP: MovedPoints, LargestMovedPoint, SmallestMovedPoint, NrMovedPoints (https://github.com/gap-system/gap/blob/v4.14.0/lib/permutat.g) ; GAP: DegreeAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/permutat.g) ; Sage: domain, degree, largest_moved_point, smallest_moved_point, non_fixed_points (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: degree (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: degree (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/perm.jl) ; Oscar: moved_points (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/perm.jl)
formal: mathlib Equiv.Perm.supportFinset
needs: permutation-groups.permutation-group 074.fixed-points
test: ⟨(24)⟩ on {1,…,5}: moved {2,4}. not: degree equals the number of moved points.
from: m:groups:domain m:groups:degree m:groups:largest_moved_point m:groups:smallest_moved_point m:groups:non_fixed_points m:groups:fixed_points

### permutation-groups.permutation-element
kind: constructor
statement: g∈Sym(S) as a function table, as disjoint cycles, as a word or as 0/1 matrix P_g with P_g e_x=e_{g(x)}; product (gh)(x)=g(h(x)). GAP and Sage write actions on the right: x^(gh)=(x^g)^h, which is the opposite product.
as-functor: elements; g↦P_g is a homomorphism for left actions.
why: none
origin: native
compute: finite support
engines: GAP: PermList, ListPerm, CycleFromList (https://github.com/gap-system/gap/blob/v4.14.0/lib/permutat.g) ; Sage: PermutationGroupElement (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/constructor.py) ; Sage: cycle_string, cycle_tuples, dict, tuple (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_element.pyx) ; Sage: matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_element.pyx) ; SymPy: Permutation (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/permutations.py) ; Oscar: perm, cperm (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/perm.jl)
formal: mathlib Equiv.Perm.permMatrix
needs: 013.standard-groups
test: (12)(23)=(123) for left actions. not: P_{gh}=P_hP_g for left actions.
from: m:groups:PermutationGroupElement m:groups:SymmetricGroupElement m:groups:cycle_string m:groups:cycle_tuples m:groups:dict m:groups:tuple m:groups:matrix m:groups:domain m:groups:list cap:groups.permutation-elements-and-morphisms

### permutation-groups.cycles
kind: method
statement: For finite support: decomposition in disjoint cycles = orbits of ⟨g⟩; cycle type, the partition of |supp g| by the lengths ≥2 (with fixed points a partition of |S| for S finite); order=lcm of lengths; sign=∏(−1)^{length−1}; g~h in Sym(S) iff equal cycle types.
as-functor: cycle type: Cl(S_n)→partitions of n, bijective; sign: homomorphism.
why: finite support for sign and type (truth).
origin: native
compute: linear
engines: GAP: Cycles, CycleLength (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; GAP: CycleStructurePerm (https://github.com/gap-system/gap/blob/v4.14.0/lib/permutat.g) ; GAP: SignPerm (https://github.com/gap-system/gap/blob/v4.14.0/lib/permutat.g) ; Sage: cycles, cycle_type, sign (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_element.pyx) ; Sage: order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: cyclic_form, cycle_structure, signature (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/permutations.py) ; Oscar: cycle_structure, sign (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/perm.jl)
formal: mathlib Equiv.Perm.cycleType ; Equiv.Perm.sign
needs: permutation-groups.permutation-element 013.conjugacy-classes
test: (123)(45): type (3,2), order 6, sign −1. not: equal types imply conjugacy in A_n.
from: m:groups:cycles m:groups:cycle_type m:groups:sign m:groups:absolute_length

### permutation-groups.symmetric-class-sizes
kind: method
statement: Class of type λ in S_n: representative with consecutive cycles, size n!/∏m_i! i^{m_i}; centralizer ∏ℤ/i≀S_{m_i}; for n≥2 the class of an even g splits into two in A_n iff parts of λ are distinct and odd.
as-functor: enumeration of partitions→Cl(S_n).
why: none
origin: native
compute: all n
engines: Sage: conjugacy_class, conjugacy_classes_representatives (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: conjugacy_classes_iterator (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py)
formal: mathlib Equiv.Perm.card_of_cycleType
needs: permutation-groups.cycles 040.centralizer
test: type (2,1) in S₃: 3 elements. not: the 5-cycles form one class in A₅.
from: cap:groups.symmetric-conjugacy-classes m:groups:conjugacy_classes_iterator m:groups:conjugacy_classes_representatives

### permutation-groups.symmetric-and-alternating
kind: constructor
statement: Sym(S), A(S) for finite S; Young subgroup ∏Sym(S_i) of a partition of S; statistics length, descents, major index with a linear order on S (Coxeter structure owned elsewhere).
as-functor: Core(Set)→Core(Grp).
why: linear order for descents and generators (i,i+1) (truth).
origin: native
compute: all finite S
engines: GAP: SymmetricGroup, AlternatingGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd) ; Sage: SymmetricGroup, AlternatingGroup, young_subgroup, major_index (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py) ; Sage: has_descent (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_element.pyx) ; Oscar: symmetric_group, alternating_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/group_constructors.jl)
formal: mathlib alternatingGroup
needs: permutation-groups.permutation-group permutation-groups.cycles
test: A₅ is simple of order 60. not: descents are invariant under relabelling.
from: m:groups:SymmetricGroup m:groups:AlternatingGroup m:groups:PermutationGroup_symalt m:groups:young_subgroup m:groups:major_index m:groups:has_descent m:groups:has_left_descent

### permutation-groups.generated
kind: method
statement: The subgroup of Sym(S) generated by permutations a_i, as an object with generators; order and membership.
as-functor: generated-groups restricted; 040.generated in Sym(S).
why: finite S for termination (computability).
origin: derived permutation-groups.forget-to-groups 040.generated
compute: closure for small groups; permutation-groups.stabilizer-chain in general
engines: GAP: Group (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: PermutationGroup, gens, strong_generating_system (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: generate (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib Subgroup.closure
needs: permutation-groups.permutation-group 040.generated
test: ⟨(12),(12…n)⟩=S_n. not: two transpositions generate S₄.
from: m:groups:gens_small m:groups:gens m:groups:from_generators cap:groups.order-and-membership

### permutation-groups.stabilizer-chain
kind: constructor
statement: Base B=(b_1,…,b_k) with only 1 fixing B pointwise; G=G^{(0)}≥G^{(1)}≥⋯, G^{(i)}=stabilizer of b_1..b_i; strong generating set; transversals U_i; each g is uniquely u_1u_2⋯u_k.
as-functor: chosen data on (S,G); conjugation transports it.
why: finite S (computability).
origin: native
compute: Schreier–Sims deterministic O(n^5) style, random with verification; sifting
engines: GAP: StabChain, BaseStabChain, StrongGeneratorsStabChain, ListStabChain, BaseOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/stbc.gd) ; Sage: base, strong_generating_system (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: schreier_sims, basic_transversals, base, strong_gens (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: new ; lean-categories LeanCategories/ForMathlib/SchreierStabilizer.lean (generators of one point stabilizer)
needs: permutation-groups.generated 040.transversal 074.stabilizer
test: S₄: base (1,2,3), orbit lengths 4,3,2. not: bases have equal length in general.
from: m:groups:base m:groups:strong_generating_system m:groups:from_gap_list cap:groups.stabilizer

### permutation-groups.order-and-membership
kind: method
statement: |G|=∏|U_i|; g∈G iff sifting g ends in 1; the factorization gives a word in the generators.
as-functor: 013.order and 040.membership.
why: none
origin: derived permutation-groups.forget-to-groups 040.membership
compute: from permutation-groups.stabilizer-chain, nearly linear in |S|·log|G|
engines: GAP: Size (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; GAP: IN (https://github.com/gap-system/gap/blob/v4.14.0/lib/list.gi) ; GAP: SiftedPermutation (https://github.com/gap-system/gap/blob/v4.14.0/lib/stbc.gd) ; Sage: order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: order (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; SymPy: contains (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; SymPy: coset_factor (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: new ; mathlib MulAction.card_orbit_mul_card_stabilizer_eq_card_group (one step |G|=|U_1|·|G_{b_1}|)
needs: permutation-groups.stabilizer-chain 040.membership 013.order
test: the cube group has order 43252003274489856000. not: membership needs a list of all elements.
from: cap:groups.order-and-membership m:groups:cardinality m:groups:order

### permutation-groups.enumeration
kind: method
statement: Enumeration of G by mixed radix in ∏U_i; random uniform element.
as-functor: 046 enumeration of U(G).
why: none
origin: derived permutation-groups.forget-to-groups 046.product-traversal
compute: from permutation-groups.stabilizer-chain
engines: GAP: Enumerator, Random (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; Sage: list, iteration, random_element (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: generate_schreier_sims (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: new
needs: permutation-groups.stabilizer-chain 046.product-traversal
test: S₃ gives 6 elements. not: the order is compatible with products.
from: m:groups:list m:groups:iteration m:groups:random_element

### permutation-groups.pointwise-setwise-stabilizers
kind: method
statement: Stabilizers of tuples by base change; of sets, partitions, labelled structures and intersections by partition backtrack.
as-functor: 074.stabilizer for induced actions on tuples, subsets, set partitions.
why: none
origin: derived permutation-groups.forget-to-g-sets 074.stabilizer
compute: base change polynomial; setwise problem at least as hard as graph isomorphism
engines: GAP: Stabilizer, OnSets, OnTuples (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: stabilizer (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: pointwise_stabilizer (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib fixingSubgroup
needs: permutation-groups.stabilizer-chain 074.stabilizer
test: setwise stabilizer of {1,2} in S₄ has order 4. not: it equals the pointwise one.
from: cap:groups.stabilizer m:groups:stabilizer

### permutation-groups.partition-backtrack
kind: method
statement: For a labelled finite structure X (graph, matrix, code): automorphism group, canonical labelling, isomorphism or transporter by refinement of ordered partitions and search.
as-functor: canonical form c(X)≅X with c(gX)=c(X); Aut(X)=stabilizer.
why: finite structures with an invariant refinement function (computability).
origin: derived permutation-groups.forget-to-g-sets 074.canonical-representative
compute: individualization–refinement
engines: Sage: canonical_relabeling, automorphism_group (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/partn_ref/refinement_binary.pyx) ; GAP: RepresentativeAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd)
formal: new
needs: 074.canonical-representative permutation-groups.pointwise-setwise-stabilizers
test: C₄ graph: Aut of order 8. not: the canonical labelling is unique as a map (it is up to Aut).
from: cap:groups.partition-refinement

### permutation-groups.orbit-and-block-methods
kind: method
statement: 074.orbits, 074.blocks-and-primitivity and 074.transitivity for S, with the induced actions on orbits, blocks, tuples, cosets.
as-functor: composite with permutation-groups.forget-to-g-sets.
why: none
origin: derived permutation-groups.forget-to-g-sets 074.blocks-and-primitivity
compute: near-linear
engines: GAP: Orbits, Blocks, IsPrimitive (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; GAP: Transitivity (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctblfuns.gd) ; Sage: orbits, blocks_all, is_primitive (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: orbits, minimal_blocks (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib MulAction.orbitRel, MulAction.IsBlock, MulAction.IsPreprimitive, MulAction.IsMultiplyPretransitive
needs: permutation-groups.forget-to-g-sets 074.orbits 074.blocks-and-primitivity
test: S_n is primitive for n≥2. not: D₈ on 4 points is.
from: cap:groups.orbit m:groups:orbits m:groups:blocks_all m:groups:is_primitive

### permutation-groups.regular-subgroup
kind: decision
statement: Existence of a subgroup R≤G regular on S; equivalently S is an R-torsor.
as-functor: property invariant under permutation isomorphism.
why: finite S (computability).
origin: native
compute: search over subgroup classes
engines: Sage: has_regular_subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: new
needs: 074.transitivity 040.subgroup-classes
test: S₄ contains regular V₄. not: PSL₂(5) on 6 points contains a regular subgroup.
from: m:groups:has_regular_subgroup

### permutation-groups.permutation-isomorphism
kind: decision
statement: (S,G)≅(S',G'): bijection b with bGb^{-1}=G'; for S=S' conjugacy in Sym(S); N_{Sym(S)}(G) is the automorphism group of (S,G).
as-functor: isomorphism in the category.
why: finite (computability).
origin: native
compute: backtrack; libraries as invariants
engines: GAP: IsConjugate, Normalizer (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: RepresentativeAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: is_isomorphic (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib Equiv.permCongrHom (conjugation Sym(S)≅Sym(S') by b), Subgroup.normalizer ; new for the category
needs: permutation-groups.permutation-group 040.conjugate-subgroups 040.normalizer
test: ⟨(12)⟩,⟨(13)⟩ in Sym(3). not: isomorphic groups are permutation isomorphic.
from: cat:permutation_groups:PermutationGroups

### permutation-groups.products-of-actions
kind: method
statement: Intransitive product on S⊔S', product action on S×S', wreath products in imprimitive action on Y×X and product action on Y^X; finest disjoint direct product decomposition of G along unions of orbits.
as-functor: functors on pairs of permutation groups.
why: finite G for the decomposition algorithm (computability).
origin: native
compute: decomposition from a stabilizer chain
engines: GAP: DirectProduct, WreathProduct, WreathProductProductAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd) ; Sage: direct_product, direct_product_permgroups, disjoint_direct_product_decomposition (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib Equiv.Perm.sumCongrHom (intransitive product), RegularWreathProduct, iteratedWreathToPermHom (regular and iterated wreath products) ; new for product actions, general wreath products and decompositions
needs: permutation-groups.permutation-group 013.limit 013.wreath-product
test: S₂×S₃ on 5 points. not: each intransitive group is a product along its orbits.
from: m:groups:direct_product m:groups:direct_product_permgroups m:groups:disjoint_direct_product_decomposition

### permutation-groups.cycle-index
kind: method
statement: Z_G=(1/|G|)Σ_g∏p_{c_i(g)}∈ℚ[p_1,p_2,…]; number of orbits on colourings with k colours Z_G(k,k,…); Pólya: substitution p_i=Σx_j^i.
as-functor: invariant of (S,G) under permutation isomorphism; Z of an intransitive product is the product.
why: finite G and S (truth).
origin: native
compute: sum over conjugacy classes
engines: GAP: CycleIndex (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: cycle_index (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/finite_permutation_groups.py)
formal: new ; mathlib MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group (orbit count), Equiv.Perm.cycleType
needs: permutation-groups.cycles 074.counting 022.polynomial-ring
test: Z_{S₂}=(p_1²+p_2)/2. not: Z_G determines G up to permutation isomorphism.
from: op:finite_permutation_groups:FinitePermutationGroups.ParentMethods.cycle_index

### permutation-groups.profile
kind: method
statement: f(n)=number of G-orbits on n-subsets; generating polynomial Σf(n)z^n=Z_G(1+z,1+z²,…); f is unimodal symmetric for finite S.
as-functor: invariant; sequences ℕ→ℕ.
why: finite S for symmetry f(n)=f(|S|−n) (truth).
origin: derived permutation-groups.forget-to-g-sets 074.counting
compute: from permutation-groups.cycle-index
engines: Sage: profile, profile_series (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/finite_permutation_groups.py)
formal: new
needs: permutation-groups.cycle-index
test: C₄: 1,1,2,1,1. not: f(n)=1 implies G=S_n (A_n).
from: op:finite_permutation_groups:FinitePermutationGroups.ParentMethods.profile op:finite_permutation_groups:FinitePermutationGroups.ParentMethods.profile_series

### permutation-groups.transitive-groups-library
kind: method
statement: Representatives T(n,k) of transitive subgroups of S_n up to conjugacy with number n, k; identification of a given transitive group; PARI labels.
as-functor: bijection isomorphism classes of transitive permutation groups of degree n↔{1..t_n}.
why: degree n≤48 for the library; the data for n=32 and n=48 are separate downloads (computability).
origin: native
compute: table lookup with invariants
engines: GAP transgrp: TransitiveGroup, NrTransitiveGroups (https://github.com/hulpke/transgrp/blob/165fc21ff497/lib/trans.gd) ; GAP: TransitiveIdentification (https://github.com/gap-system/gap/blob/v4.14.0/lib/grpperm.gd) ; Sage: TransitiveGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py) ; Sage: transitive_number (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py) ; Oscar: transitive_group, transitive_group_identification (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/libraries/transitivegroups.jl)
formal: new
needs: permutation-groups.permutation-isomorphism 074.transitivity
test: 5 transitive groups of degree 4. not: T(4,2) is cyclic.
from: m:groups:TransitiveGroup m:groups:TransitiveGroups m:groups:TransitiveGroupsAll m:groups:TransitiveGroupsOfDegree m:groups:transitive_number cap:groups.pari-transitive-groups

### permutation-groups.primitive-groups-library
kind: method
statement: Representatives of primitive groups of degree n up to conjugacy with O'Nan–Scott type and simple socle; identification.
as-functor: as permutation-groups.transitive-groups-library.
why: n<8192 for availability (computability).
origin: native
compute: table lookup
engines: GAP primgrp: PrimitiveGroup, NrPrimitiveGroups, PrimitiveIdentification (https://github.com/gap-packages/primgrp/blob/8c4376147350/lib/primitiv.gd) ; GAP: ONanScottType (https://github.com/gap-system/gap/blob/v4.14.0/lib/grpperm.gd) ; Sage: PrimitiveGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py) ; Sage: group_primitive_id (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: primitive_group, primitive_group_identification (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/libraries/primitivegroups.jl)
formal: new
needs: permutation-groups.permutation-isomorphism 074.blocks-and-primitivity
test: degree 5: 5 groups. not: degree 4: V₄ is primitive.
from: m:groups:PrimitiveGroup m:groups:PrimitiveGroups m:groups:PrimitiveGroupsAll m:groups:PrimitiveGroupsOfDegree m:groups:group_primitive_id

### permutation-groups.small-named-groups
kind: constructor
statement: Cyclic on n points; dihedral of order 2n on n points; Klein four; quaternion, dicyclic, semidihedral, split metacyclic ⟨x,y|x^{p^{m−1}},y^p,yxy^{-1}=x^{1+p^{m−2}}⟩, generalized dihedral A⋊⟨−1⟩ for abelian A, with stated permutation action.
as-functor: functions of parameters; the last a functor of A.
why: parameters: p^m with m≥3 for metacyclic (truth).
origin: native
compute: all
engines: Sage: CyclicPermutationGroup, DihedralGroup, KleinFourGroup, QuaternionGroup, DiCyclicGroup, SemidihedralGroup, SplitMetacyclicGroup, GeneralDihedralGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py) ; GAP: CyclicGroup, DihedralGroup, QuaternionGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd)
formal: mathlib DihedralGroup, QuaternionGroup (dicyclic of order 4n), IsKleinFour, IsCyclic ; new for semidihedral, metacyclic and generalized dihedral groups and the permutation actions
needs: permutation-groups.permutation-group operator-groups.semidirect
test: generalized dihedral of ℤ/n is dihedral. not: that of (ℤ/2)^k is nonabelian.
from: m:groups:CyclicPermutationGroup m:groups:DihedralGroup m:groups:KleinFourGroup m:groups:QuaternionGroup m:groups:DiCyclicGroup m:groups:SemidihedralGroup m:groups:SplitMetacyclicGroup m:groups:GeneralDihedralGroup m:groups:PermutationGroup_unique m:groups:is_commutative cap:groups.permutation-named-and-cube

### permutation-groups.projective-linear-groups
kind: constructor
statement: PGL_n(q), PSL_n(q) on points of P^{n−1}(𝔽_q); PSp_{2n}(q); PGU_n(q), PSU_n(q) on isotropic points of P^{n−1}(𝔽_{q²}); Suzuki groups Sz(q), q=2^{2m+1}, on q²+1 points; base field recorded.
as-functor: images of matrix-groups acting on lines; functor in the space for semilinear isomorphisms.
why: none
origin: native
compute: all q within field arithmetic
engines: GAP: PGL, PSL, PSp, PGU, PSU (https://github.com/gap-system/gap/blob/v4.14.0/grp/classic.gd) ; GAP: SuzukiGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/suzuki.gd) ; GAP: ReeGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/ree.gd) ; Sage: PGL, PSL, PSp, PGU, PSU, SuzukiGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py)
formal: mathlib Matrix.ProjectiveSpecialLinearGroup
needs: permutation-groups.permutation-group matrix-groups.general-linear matrix-groups.projective-action
test: PSL₂(4)≅PSL₂(5)≅A₅. not: PSL₂(3) is simple.
from: m:groups:PGL m:groups:PSL m:groups:PSp m:groups:PGU m:groups:PSU m:groups:SuzukiGroup m:groups:PermutationGroup_plg m:groups:PermutationGroup_pug m:groups:base_ring m:groups:field_of_definition cap:groups.permutation-named-and-cube

### permutation-groups.sporadic-groups
kind: constructor
statement: Mathieu groups M_9,…,M_12,M_21,…,M_24; Janko J_1,J_2,J_3; Suzuki sporadic group, by stored generators.
as-functor: constants.
why: none
origin: native
compute: stored permutation generators; larger ones by atlas representations
engines: GAP: MathieuGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd) ; Sage: MathieuGroup, JankoGroup, SuzukiSporadicGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py) ; Oscar: mathieu_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/group_constructors.jl) ; Oscar: atlas_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/libraries/atlasgroups.jl)
formal: new
needs: permutation-groups.permutation-group
test: |M₁₁|=7920. not: M_9 is simple.
from: m:groups:MathieuGroup m:groups:JankoGroup m:groups:SuzukiSporadicGroup cap:groups.permutation-named-and-cube

### permutation-groups.puzzle-group
kind: constructor
statement: The Rubik cube group: generated by six face turns on 48 facelets; a state is reachable iff corner permutation parity equals edge parity, corner twist sum 0 mod 3, edge flip sum 0 mod 2; solving is factorization.
as-functor: constant object with generators.
why: none
origin: native
compute: word by permutation-groups.order-and-membership or two-phase search
engines: Sage: RubiksCube, CubeGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/cubegroup.py)
formal: new
needs: permutation-groups.generated generated-groups.factorization
test: index of the group in the group of all reassemblies is 12. not: a single edge flip is reachable.
from: cap:groups.permutation-named-and-cube

### permutation-groups.subgroup-structure-methods
kind: method
statement: Centralizer, normalizer, intersection, classes, Sylow, series, automorphisms of 040 and finite-groups in this representation.
as-functor: composite with permutation-groups.forget-to-groups.
why: none
origin: derived permutation-groups.forget-to-groups 040.normalizer
compute: backtrack with refinement; solvable radical method
engines: GAP: Centralizer (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd) ; GAP: Normalizer, SylowSubgroup, SolvableRadical (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: ConjugacyClasses (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: centralizer, normalizer, composition_series (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: centralizer, derived_series (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib Subgroup.centralizer, Subgroup.normalizer, Sylow ; new for their computation in a permutation representation
needs: permutation-groups.stabilizer-chain 040.normalizer 040.centralizer finite-groups.sylow 013.conjugacy-classes
test: C_{S₅}((12)) has order 12. not: centralizers are normal.
from: cap:groups.permutation-actions-and-structure cap:groups.libgap-carriers-and-elements cap:groups.libgap-adapters
