# coxeter-systems: Coxeter systems
objects: A pair (W,S): a group W and a set S of generators with W = <S | (st)^{m(s,t)} = 1 for m(s,t) < ∞>, m a Coxeter matrix on S; S may be infinite. Then m(s,t) is the order of st.
morphisms: Homomorphisms induced by maps of S preserving m; the main case is bijections and inclusions of subsets of S.
kind: chosen
paired-with: coxeter-groups; coxeter-systems.forget-generators
equality: Elements: equality in W, decided by reduced words (Tits) for every S with decidable equality; two systems are isomorphic when their matrices are.
forgets-to: coxeter-systems.forget-generators coxeter-systems.matrix-of
parallel-routes: none

### coxeter-systems.forget-generators
kind: functor
statement: (W,S) ↦ W; faithful, not full, and not injective on isomorphism classes.
as-functor: Functor Coxeter systems → coxeter-groups.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.coxeter_groups CoxeterGroups (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html)
formal: new, for mathlib CoxeterSystem
needs: coxeter-groups.inclusion
test: (S_3,{(12),(23)}) and (S_3,{(12),(13)}) map to the same group; not: every automorphism of W comes from a permutation of S.
from: cat:coxeter_groups:CoxeterGroups

### coxeter-systems.matrix-of
kind: functor
statement: (W,S) ↦ m with m(s,t) = order of st. It is an equivalence, on isomorphisms, with Coxeter matrices; the inverse is coxeter-systems.from-coxeter-matrix.
as-functor: Functor to the groupoid of Coxeter matrices of cartan-types.
why: none
origin: native
compute: lookup, or order of st when W is given otherwise
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ParentMethods.{coxeter_matrix, coxeter_diagram, coxeter_type, index_set} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html); Oscar: coxeter_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/CoxeterGroup.jl)
formal: mathlib CoxeterMatrix, CoxeterSystem.simple_mul_simple_pow ((st)^m = 1), CoxeterMatrix.reindexGroupEquiv (isomorphic matrices) ; new for the exact order of st and the equivalence
needs: cartan-types.coxeter-matrix
test: for S_4 with adjacent transpositions the entries are 3,3,2; not: the matrix of the infinite dihedral group has a finite off-diagonal entry.
from: op:coxeter_groups:CoxeterGroups.ParentMethods.coxeter_diagram op:coxeter_groups:CoxeterGroups.ParentMethods.coxeter_matrix op:coxeter_groups:CoxeterGroups.ParentMethods.coxeter_type op:coxeter_groups:CoxeterGroups.ParentMethods.index_set op:weyl_groups:WeylGroups.ParentMethods.coxeter_matrix cap:combinatorics.enumeration-and-structures; Sage names of the same operation: categories.weyl_groups WeylGroups.ParentMethods.coxeter_matrix combinat.root_system.reflection_group_real RealReflectionGroup.{coxeter_diagram, coxeter_matrix}

### coxeter-systems.from-coxeter-matrix
kind: constructor
statement: W(m) = free group on I modulo (ij)^{m_ij}, m_ij < ∞. A map f: I → G extends to a homomorphism W(m) → G exactly when (f(i)f(j))^{m_ij} = 1 for all i,j with m_ij < ∞; the extension is unique.
as-functor: Left adjoint type universal property: functor from Coxeter matrices with label-dividing maps to groups.
why: none
origin: native
compute: I with decidable equality; elements as reduced words or matrices of the geometric representation
engines: Sage: sage.combinat.root_system.coxeter_group CoxeterGroup (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/coxeter_group.html), sage.combinat.root_system.cartan_matrix CartanMatrix.reflection_group (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html); Oscar: weyl_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/test/WeylGroup-test.jl); Chevie.jl: coxeter_group (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl)
formal: mathlib CoxeterMatrix.Group, CoxeterMatrix.toCoxeterSystem, CoxeterSystem.lift (the universal property, also for monoids), CoxeterSystem.ext_simple (uniqueness)
needs: coxeter-systems.matrix-of 012.free-monoid
test: the map S → {±1}, s ↦ -1, extends to the sign character; not: s_i ↦ i defines a homomorphism from W(A2) to Z.
from: cap:groups.coxeter-reflection m:groups:cartan_type m:groups:index_set cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.reflection_group_real ReflectionGroup

### coxeter-systems.simple-reflections
kind: map
statement: The inclusion S → W, i ↦ s_i. Left and right multiplication by s_i and conjugation by s_i change length by ±1 and by -2, 0 or 2.
as-functor: Natural map of sets for morphisms of systems.
why: none
origin: native
compute: lookup and one multiplication
engines: Sage: sage.categories.complex_reflection_or_generalized_coxeter_groups ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.{simple_reflection, simple_reflections, index_set, group_generators, number_of_simple_reflections, from_reduced_word} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/complex_reflection_or_generalized_coxeter_groups.html), sage.categories.complex_reflection_or_generalized_coxeter_groups ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.{apply_simple_reflection, apply_simple_reflection_left, apply_simple_reflection_right, apply_simple_reflections, apply_reflections, apply_conjugation_by_simple_reflection}; Oscar: gens (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/ActionPolyRing/src/Content.jl)
formal: mathlib CoxeterSystem.simple, CoxeterSystem.length_mul_simple, CoxeterSystem.length_simple_mul (length changes by 1; the statement on conjugation follows)
needs: coxeter-systems.from-coxeter-matrix
test: s_i² = 1; not: s_1s_2 = s_2s_1 in type A2.
from: m:groups:simple_reflection op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.apply_conjugation_by_simple_reflection op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.apply_reflections op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.apply_simple_reflection op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.apply_simple_reflection_left op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.apply_simple_reflection_right op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.apply_simple_reflections op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.from_reduced_word op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.group_generators op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.index_set op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.number_of_simple_reflections op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.simple_reflection op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.simple_reflections cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.weyl_group WeylGroupElement.apply_simple_reflection combinat.root_system.weyl_group *.simple_reflection* combinat.root_system.reflection_group_real RealReflectionGroup.simple_root_index

### coxeter-systems.length
kind: method
statement: ℓ(w) = least k with w = s_{i_1}…s_{i_k}; ℓ(w) = number of reflections t with ℓ(tw) < ℓ(w). ℓ(w^-1) = ℓ(w), and ℓ(ws) = ℓ(w) ± 1.
as-functor: Function invariant under isomorphisms of systems and compatible with parabolic inclusions.
why: none
origin: native
compute: every system with S decidable; strip descents
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.length (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.{elements_of_length, random_element_of_length}; Oscar: length (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/ActionPolyRing/src/Content.jl); GAP: Length (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib CoxeterSystem.length, CoxeterSystem.length_inv, CoxeterSystem.length_mul_simple ; lean-categories LeanCategories/ForMathlib/Coxeter/StrongExchange.lean (the inversion sequence of a reduced word lists exactly the inversions; with CoxeterSystem.IsReduced.nodup_leftInvSeq this gives the count)
needs: coxeter-systems.simple-reflections
test: the longest element of S_4 has length 6; not: ℓ(uv) = ℓ(u) + ℓ(v).
from: op:coxeter_groups:CoxeterGroups.ElementMethods.length op:coxeter_groups:CoxeterGroups.ParentMethods.elements_of_length op:coxeter_groups:CoxeterGroups.ParentMethods.random_element_of_length cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.reflection_group_element *.length

### coxeter-systems.reduced-words
kind: method
statement: The set Red(w) of words of length ℓ(w) representing w; by Matsumoto-Tits it is one class under braid moves sts… = tst… (m(s,t) letters each). Commutation classes and the braid graph are its quotients and graph structure.
as-functor: Functor from the discrete set W to graphs; reversal gives Red(w) ≅ Red(w^-1).
why: none
origin: native
compute: finite set for each w; breadth-first search by braid moves or by descents
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{reduced_word, reduced_words, reduced_words_iter, reduced_word_graph, reduced_word_reverse_iterator} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.{braid_orbit, braid_orbit_iter, braid_relations}, sage.combinat.root_system.braid_orbit BraidOrbit (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/braid_orbit.html), sage.combinat.root_system.braid_move_calculator BraidMoveCalculator.{chain_of_reduced_words, put_in_front} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/braid_move_calculator.html); Oscar: reduced_expressions (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/WeylGroup.jl), word (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/GModule/src/Cohomology.jl), braid_moves (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/WeylGroup.jl); Macaulay2: reducedWords (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Permutations.m2)
formal: mathlib CoxeterSystem.IsReduced
needs: coxeter-systems.length
test: the longest element of S_4 has 16 reduced words; not: every element has a unique reduced word.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.reduced_word op:coxeter_groups:CoxeterGroups.ElementMethods.reduced_word_graph op:coxeter_groups:CoxeterGroups.ElementMethods.reduced_word_reverse_iterator op:coxeter_groups:CoxeterGroups.ElementMethods.reduced_words op:coxeter_groups:CoxeterGroups.ElementMethods.reduced_words_iter op:coxeter_groups:CoxeterGroups.ParentMethods.braid_orbit op:coxeter_groups:CoxeterGroups.ParentMethods.braid_orbit_iter op:coxeter_groups:CoxeterGroups.ParentMethods.braid_relations cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.reflection_group_element *.reduced_word* combinat.root_system.reflection_group_c reduced_word_c

### coxeter-systems.descents
kind: method
statement: D_R(w) = {i : ℓ(ws_i) < ℓ(w)}, D_L(w) = D_R(w^-1); w = 1 iff D_R(w) = ∅. The parabolic subgroup generated by D_R(w) is finite.
as-functor: Functions W → subsets of S, equivariant for isomorphisms of systems.
why: finiteness of the parabolic subgroup is a conclusion: it has a longest element
origin: native
compute: one length comparison per generator, or sign of a root
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{descents, first_descent, has_descent, has_left_descent, has_right_descent} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html); Chevie.jl: leftdescents (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl)
formal: mathlib CoxeterSystem.IsRightDescent, CoxeterSystem.exists_rightDescent_of_ne_one ; new for the finite parabolic subgroup
needs: coxeter-systems.length
test: for the permutation 312 in one-line notation there is exactly one right descent; not: an element ≠ 1 can have no descent.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.descents op:coxeter_groups:CoxeterGroups.ElementMethods.first_descent op:coxeter_groups:CoxeterGroups.ElementMethods.has_descent op:coxeter_groups:CoxeterGroups.ElementMethods.has_left_descent op:coxeter_groups:CoxeterGroups.ElementMethods.has_right_descent cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.weyl_group WeylGroupElement.{has_descent, has_left_descent, has_right_descent} combinat.root_system.reflection_group_element RealReflectionGroupElement.{has_descent, has_left_descent}

### coxeter-systems.reflections
kind: method
statement: T = {wsw^-1}, the set of reflections, in bijection with positive roots of the geometric representation; inversions N(w) = {t ∈ T : ℓ(tw) < ℓ(w)} with |N(w)| = ℓ(w), listed along a reduced word as t_k = s_{i_1}…s_{i_k}…s_{i_1}.
as-functor: T is a functor to sets on isomorphisms and parabolic inclusions; N(uv) = N(u) △ uN(v)u^-1.
why: finite S: with infinite S even A1^∞ has infinitely many reflections
origin: native
compute: N(w) finite and computable for every w; T enumerable, finite iff W is finite for finite S
engines: Sage: sage.categories.complex_reflection_or_generalized_coxeter_groups ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.{reflection, reflections, reflection_index_set} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/complex_reflection_or_generalized_coxeter_groups.html), sage.categories.complex_reflection_or_generalized_coxeter_groups ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.is_reflection, sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{inversions_as_reflections, left_inversions_as_reflections} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ParentMethods.inversion_sequence (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html); Chevie.jl: inversions (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl)
formal: mathlib CoxeterSystem.IsReflection, CoxeterSystem.IsLeftInversion, CoxeterSystem.leftInvSeq, CoxeterSystem.IsReduced.nodup_leftInvSeq (distinct entries), CoxeterSystem.length_leftInvSeq ; lean-categories LeanCategories/ForMathlib/Coxeter/StrongExchange.lean (every inversion occurs in the sequence; strong exchange) ; new for the bijection with positive roots
needs: coxeter-systems.length
test: S_4 has 6 reflections; not: every involution of S_4 is a reflection.
from: m:groups:reflection_index_set m:groups:reflections op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.reflections_from_w0 op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ElementMethods.is_reflection op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.reflection op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.reflection_index_set op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.reflections op:coxeter_groups:CoxeterGroups.ElementMethods.inversions_as_reflections op:coxeter_groups:CoxeterGroups.ElementMethods.left_inversions_as_reflections op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.inversion_sequence cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.weyl_group WeylGroup_gens.reflections combinat.root_system.weyl_group WeylGroup_permutation.{distinguished_reflections, reflection_index_set, number_of_reflections} combinat.root_system.reflection_group_element RealReflectionGroupElement.inversion_set

### coxeter-systems.geometric-representation
kind: functor
statement: On V = R^(S) (finitely supported vectors) with form B(e_s,e_t) = -cos(π/m), s acts by x ↦ x - 2B(x,e_s)e_s; the representation W → O(V,B) is faithful, and roots We_s split into positive and negative; ws > w iff w(e_s) > 0.
as-functor: Functor from Coxeter systems to bilinear real modules with W-action, on isomorphisms and parabolic inclusions.
why: finite support: B(x,y) is a sum over S
origin: native
compute: finite m: over the real subfield of a cyclotomic field; infinite labels use B = -1
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ParentMethods.{canonical_representation, reflection_representation} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ElementMethods.canonical_matrix, sage.categories.finite_complex_reflection_groups FiniteComplexReflectionGroups.ElementMethods.to_matrix (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_complex_reflection_groups.html); Chevie.jl: reflrep (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl)
formal: lean-categories LeanCategories/Algebra/CoxeterPlaneData.lean (the Gram matrix of the form B) ; new for the representation, its faithfulness and the sign of roots
needs: coxeter-systems.from-coxeter-matrix
test: for A2 the matrix of s_1 has trace 0 on the 2-dimensional V; not: the form B is positive definite for affine types.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.canonical_matrix op:coxeter_groups:CoxeterGroups.ParentMethods.canonical_representation op:coxeter_groups:CoxeterGroups.ParentMethods.reflection_representation op:finite_complex_reflection_groups:FiniteComplexReflectionGroups.ElementMethods.to_matrix cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.reflection_group_element ComplexReflectionGroupElement.canonical_matrix

### coxeter-systems.longest-element
kind: method
statement: If W is finite there is exactly one element w_0 of maximal length; w_0² = 1, ℓ(ww_0) = ℓ(w_0) - ℓ(w), and s ↦ w_0sw_0 is a diagram automorphism. For J ⊆ S with W_J finite, w_0(J) is the longest element of W_J.
as-functor: Point of W, natural for isomorphisms.
why: finite: an infinite Coxeter group has elements of arbitrary length
origin: native
compute: multiply by ascents until none
engines: Sage: sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ParentMethods.long_element (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html); Oscar: longest_element (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/WeylGroup.jl); GAP: LongestWeylWordPerm (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd); Chevie.jl: longest (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl)
formal: lean-categories LeanCategories/Algebra/SatakeDiagramData.lean (the predicate of the longest element of W_X for a Cartan matrix) ; new for Coxeter systems, with existence and uniqueness
needs: coxeter-systems.length
test: for B2, w_0 = -1 on V; not: w_0 is central in S_3.
from: op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.w0 op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.long_element cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.weyl_group WeylGroup_gens.long_element_hardcoded

### coxeter-systems.parabolic-factorization
kind: theorem
statement: For J ⊆ S, W_J = <J> is a Coxeter system with matrix restricted to J, W_J ∩ S = J, and every w is uniquely w = w^J w_J with w_J ∈ W_J, w^J the unique shortest element of wW_J, lengths adding.
as-functor: W_J is functorial in J (functor from the poset of subsets of S to subgroups); W^J is a set of representatives of W/W_J.
why: none
origin: native
compute: strip descents in J
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{coset_representative, is_grassmannian, support, has_full_support} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.grassmannian_elements, sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ElementMethods.covered_reflections_subgroup (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html); Oscar: parabolic_subgroup (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/WeylGroup.jl); Chevie.jl: reduced (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl)
formal: lean-categories LeanCategories/ForMathlib/Coxeter/Parabolic.lean (the subgroups W_J, the unique factorization into a minimal coset representative and an element of W_J, additivity of lengths) ; new for W_J as a Coxeter system with the restricted matrix and W_J ∩ S = J
needs: coxeter-systems.descents
test: S_4/W_J for J = {1,3} has 6 representatives; not: W_J is always normal in W.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.coset_representative op:coxeter_groups:CoxeterGroups.ElementMethods.has_full_support op:coxeter_groups:CoxeterGroups.ElementMethods.is_grassmannian op:coxeter_groups:CoxeterGroups.ElementMethods.support op:coxeter_groups:CoxeterGroups.ParentMethods.grassmannian_elements op:finite_coxeter_groups:FiniteCoxeterGroups.ElementMethods.covered_reflections_subgroup cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.reflection_group_element RealReflectionGroupElement.coset_representative combinat.root_system.reflection_group_real RealReflectionGroup.Element.{left_coset_representatives, right_coset_representatives} combinat.root_system.reflection_group_real RealReflectionGroup.right_coset_representatives combinat.root_system.weyl_group ClassicalWeylSubgroup.{simple_reflections, weyl_group} combinat.root_system.reflection_group_c {parabolic_iteration_application, reduce_in_coset}

### coxeter-systems.demazure-product
kind: method
statement: The associative product with u ∗ s = us if us > u and u otherwise; u ∗ v = max{u'v' : u' ≤ u, v' ≤ v} for Bruhat order. (W,∗) is the 0-Hecke monoid.
as-functor: Functor from Coxeter systems to monoids with underlying set W.
why: none
origin: native
compute: apply letters of a reduced word
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{apply_demazure_product, apply_simple_projection, min_demazure_product_greater} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.{demazure_product, simple_projection, simple_projections}
formal: new
needs: coxeter-systems.descents coxeter-groups.bruhat-order
test: s ∗ s = s; not: ∗ is cancellative.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.apply_demazure_product op:coxeter_groups:CoxeterGroups.ElementMethods.apply_simple_projection op:coxeter_groups:CoxeterGroups.ElementMethods.min_demazure_product_greater op:coxeter_groups:CoxeterGroups.ParentMethods.demazure_product op:coxeter_groups:CoxeterGroups.ParentMethods.simple_projection op:coxeter_groups:CoxeterGroups.ParentMethods.simple_projections

### coxeter-systems.deodhar-lift
kind: theorem
statement: Let J ⊆ S, w ∈ W and vW_J a coset. If wW_J ≤ vW_J in the Bruhat order of minimal representatives, the set {x ∈ vW_J : w ≤ x} has a unique Bruhat-minimal element (lift up); if vW_J ≤ wW_J, the set {x ∈ vW_J : x ≤ w} has a unique Bruhat-maximal element (lift down).
as-functor: Order-theoretic adjoints to the projection W → W/W_J on the intervals where they are defined; equivariant for isomorphisms of (W,S,J).
why: finitely generated: computability only
origin: native
compute: every finitely generated system; recursion on descents using the lifting property
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{deodhar_factor_element, deodhar_lift_down, deodhar_lift_up} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html)
formal: new
needs: coxeter-systems.parabolic-factorization coxeter-groups.bruhat-order
test: for w = 1 the lift up to the coset W_J is 1; not: the lift down exists for every coset (for w = 1 only the coset W_J has one).
from: op:coxeter_groups:CoxeterGroups.ElementMethods.deodhar_factor_element op:coxeter_groups:CoxeterGroups.ElementMethods.deodhar_lift_down op:coxeter_groups:CoxeterGroups.ElementMethods.deodhar_lift_up

### coxeter-systems.coxeter-elements
kind: method
statement: For finite S the products of all s ∈ S in some order; for a forest diagram they are all conjugate. For finite irreducible W their common order is the Coxeter number h, with |T| = h|S|/2.
as-functor: Subset of W invariant under diagram automorphisms.
why: finite S: the product must be finite; forest: for a cycle diagram there are several conjugacy classes
origin: native
compute: orientations of the diagram
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ParentMethods.{coxeter_element, standard_coxeter_elements} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ElementMethods.is_coxeter_element (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html); Chevie.jl: coxnum (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/PermRoot.jl)
formal: lean-categories LeanCategories/Algebra/CoxeterPlaneData.lean (the bipartite Coxeter element and the Coxeter plane, definitions) ; new for all orders, conjugacy and the Coxeter number
needs: coxeter-systems.simple-reflections
test: in S_n they are n-cycles, of which 2^{n-2} are standard; not: every n-cycle of S_4 is a product of the simple reflections in some order.
from: op:coxeter_groups:CoxeterGroups.ParentMethods.coxeter_element op:coxeter_groups:CoxeterGroups.ParentMethods.standard_coxeter_elements op:finite_coxeter_groups:FiniteCoxeterGroups.ElementMethods.is_coxeter_element cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.reflection_group_complex IrreducibleComplexReflectionGroup.Element.is_coxeter_element

### coxeter-systems.fully-commutative
kind: method
statement: w is fully commutative when any two reduced words are related by commutations st = ts only, i.e. no reduced word contains a braid sts… of length m(s,t) ≥ 3. Its words are linear extensions of a heap, a labelled poset.
as-functor: Functor to heaps on isomorphisms and parabolic inclusions; Cartier-Foata normal form is a canonical representative.
why: none
origin: native
compute: test all braid factors; enumeration by length; finitely many exactly for types A,B,D,E_n,F_n,H_n,I_2(m)
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.is_fully_commutative (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.fully_commutative_elements, sage.combinat.fully_commutative_elements {FullyCommutativeElements, FullyCommutativeElement} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/fully_commutative_elements.html), sage.combinat.root_system.braid_orbit is_fully_commutative (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/braid_orbit.html)
formal: new
needs: coxeter-systems.reduced-words
test: S_n has Catalan(n) fully commutative elements; not: the longest element of S_3 is fully commutative.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.is_fully_commutative op:coxeter_groups:CoxeterGroups.ParentMethods.fully_commutative_elements cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.fully_commutative_elements *

### coxeter-systems.coxeter-complex
kind: constructor
statement: For finite S, the simplicial complex whose simplices are cosets wW_J, J ⊊ S, ordered by reverse inclusion; the poset of all cosets including W and singletons. For finite W it triangulates the sphere of dimension |S|-1, and it is dual to the boundary of the permutahedron, the convex hull of a generic W-orbit.
as-functor: Functor to simplicial complexes with W-action.
why: finite W: for the sphere; for infinite irreducible W the complex is contractible
origin: native
compute: finite W; coset enumeration
engines: Sage: sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ParentMethods.{coxeter_complex, coxeter_poset, permutahedron} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html)
formal: new
needs: coxeter-systems.parabolic-factorization
test: for S_3 it is a hexagon; not: for S_4 it has 12 facets (it has 24).
from: op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.coxeter_complex op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.coxeter_poset op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.permutahedron

### coxeter-systems.bruhat-cone
kind: constructor
statement: For u ≤ v in a finite crystallographic system, the cone generated by the roots (upper cone: β with u < s_βu ≤ v; lower: s_βv < v, s_βv ≥ u), a polyhedral cone in the root space.
as-functor: Function on Bruhat intervals to cones, equivariant for isomorphisms.
why: finite: finitely many reflections
origin: native
compute: finite W
engines: Sage: sage.categories.weyl_groups WeylGroups.ParentMethods.bruhat_cone (https://doc.sagemath.org/html/en/reference/categories/sage/categories/weyl_groups.html), sage.combinat.root_system.reflection_group_real RealReflectionGroup.bruhat_cone (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/reflection_group_real.html)
formal: new
needs: coxeter-groups.bruhat-order
test: for u = v it is {0}; not: it is always a full-dimensional cone.
from: op:weyl_groups:WeylGroups.ParentMethods.bruhat_cone cap:combinatorics.enumeration-and-structures

### coxeter-systems.braid-group
kind: functor
statement: B(W,S) = <S | sts… = tst… (m(s,t) factors)>, the Artin group, with W its quotient by s² and w ↦ w̃ (lift of reduced words) a section of sets that is multiplicative when lengths add; for finite W it is a Garside group.
as-functor: Functor from Coxeter systems to groups; natural transformation B → W.
why: finite: Garside element w̃_0; the word problem for general Artin groups is open
origin: derived coxeter-systems.matrix-of artin-groups.to-presented-groups
compute: presentation always; normal forms for finite W
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ParentMethods.braid_group_as_finitely_presented_group (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html); Chevie.jl: BraidMonoid (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/Garside.jl)
formal: new
needs: coxeter-systems.reduced-words coxeter-systems.matrix-of artin-groups.to-presented-groups
test: for A1 it is Z; not: B(S_3) is finite.
from: op:coxeter_groups:CoxeterGroups.ParentMethods.braid_group_as_finitely_presented_group

### coxeter-systems.sign-representation
kind: functor
statement: The homomorphism ε: W → {±1}, s ↦ -1, ε(w) = (-1)^{ℓ(w)}; homomorphisms W → R^× correspond to functions from the W-conjugacy classes in S (components of the graph of odd labels) to {x ∈ R : x² = 1}.
as-functor: Functor to one-dimensional representations over any commutative ring.
why: none
origin: native
compute: length parity
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ParentMethods.sign_representation (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html)
formal: mathlib CoxeterSystem.lengthParity (values in the multiplicative form of ZMod 2), CoxeterSystem.lengthParity_simple, CoxeterSystem.lift (all homomorphisms) ; new for the description by classes in S
needs: coxeter-systems.length
test: B2 has 4 linear characters over Q; not: S_4 has 4 linear characters over Q.
from: m:groups:sign_representation op:coxeter_groups:CoxeterGroups.ParentMethods.sign_representation

### coxeter-systems.coxeter-knuth
kind: method
statement: Coxeter-Knuth graph on reduced words of w in types A, B, D: moves that preserve Edelman-Greene insertion (for A: Knuth moves and i,i+1,i ↔ i+1,i,i+1 on three adjacent letters). Components correspond to insertion tableaux.
as-functor: Quotient of the discrete functor Red; refines coxeter-systems.reduced-words graph differently from commutation classes.
why: types A,B,D: the local moves are defined by an insertion existing in these types
origin: native
compute: finite graph for each w
engines: Sage: sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ElementMethods.{coxeter_knuth_graph, coxeter_knuth_neighbor} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html)
formal: new
needs: coxeter-systems.reduced-words young-tableaux.edelman-greene
test: the 16 reduced words of w_0 in S_4 form one component; not: the graph of an element is always connected.
from: op:finite_coxeter_groups:FiniteCoxeterGroups.ElementMethods.coxeter_knuth_graph op:finite_coxeter_groups:FiniteCoxeterGroups.ElementMethods.coxeter_knuth_neighbor

### coxeter-systems.irreducible-components
kind: method
statement: S decomposes into connected components S_k of the diagram and W is the restricted direct product of the W_{S_k}; W is irreducible if there is one component. W is commutative iff m(s,t) = 2 for all s ≠ t.
as-functor: Functor to families of irreducible systems.
why: none
origin: native
compute: graph search
engines: Sage: sage.categories.complex_reflection_or_generalized_coxeter_groups ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.{irreducible_components, irreducible_component_index_sets, is_irreducible, is_reducible, number_of_irreducible_components} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/complex_reflection_or_generalized_coxeter_groups.html), sage.categories.complex_reflection_or_generalized_coxeter_groups ComplexReflectionOrGeneralizedCoxeterGroups.Irreducible.ParentMethods.irreducible_components, sage.categories.coxeter_groups CoxeterGroups.ParentMethods.is_commutative (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html); Oscar: irreducible_factors (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/WeylGroup.jl)
formal: new
needs: coxeter-systems.matrix-of cartan-types.subdiagram-and-components
test: W(A1×A2) has two components; not: D4 has two components.
from: cat:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.Irreducible op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.SubcategoryMethods.Irreducible op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.Irreducible.ParentMethods.irreducible_components op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.irreducible_component_index_sets op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.irreducible_components op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.is_irreducible op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.is_reducible op:complex_reflection_or_generalized_coxeter_groups:ComplexReflectionOrGeneralizedCoxeterGroups.ParentMethods.number_of_irreducible_components op:coxeter_groups:CoxeterGroups.ParentMethods.is_commutative

### coxeter-systems.kazhdan-lusztig-cells
kind: method
statement: Left, right and two-sided cells: classes of the preorder generated by x ≤_L y when C_x occurs in C_sC_y in the Hecke algebra; every left cell carries a representation of the Hecke algebra.
as-functor: Partitions of W natural for isomorphisms; inversion exchanges left and right cells.
why: none
origin: native
compute: finite W via Kazhdan-Lusztig polynomials
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.kazhdan_lusztig_cell (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.kazhdan_lusztig_cells
formal: lean-categories LeanCategories/ForMathlib/HeckeLeftCellModuleData.lean (the quotient module of a cell, for a preorder and basis that are supplied) ; new for the canonical basis, the preorders, the cells and the action
needs: hecke-algebras.kazhdan-lusztig-basis
test: for S_n left cells correspond to a fixed recording tableau, 4 cells for S_3; not: S_3 has 6 left cells.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.kazhdan_lusztig_cell op:coxeter_groups:CoxeterGroups.ParentMethods.kazhdan_lusztig_cells

### coxeter-systems.group-algebra-operators
kind: method
statement: On K[W] the operators T_i(w) = π-type Demazure-Lusztig: (q_1+q_2)π_i(w) - q_2 ws_i, where π_i(w) = max(w,ws_i); joint eigenvectors of Y-operators for affine W.
as-functor: Representation of hecke-algebras.iwahori-hecke on the group algebra, natural for isomorphisms.
why: none
origin: native
compute: each basis element
engines: Sage: sage.categories.coxeter_group_algebras CoxeterGroupAlgebras.ParentMethods.{demazure_lusztig_operators, demazure_lusztig_operator_on_basis, demazure_lusztig_eigenvectors} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_group_algebras.html), sage.categories.coxeter_group_algebras CoxeterGroupAlgebras
formal: new
needs: coxeter-systems.demazure-product hecke-algebras.iwahori-hecke
test: for q_1 = 1, q_2 = -1 it is right multiplication by s_i; not: for q_1 = 1, q_2 = 0 it is invertible.
from: cat:coxeter_group_algebras:CoxeterGroupAlgebras op:coxeter_group_algebras:CoxeterGroupAlgebras.ParentMethods.demazure_lusztig_eigenvectors op:coxeter_group_algebras:CoxeterGroupAlgebras.ParentMethods.demazure_lusztig_operator_on_basis op:coxeter_group_algebras:CoxeterGroupAlgebras.ParentMethods.demazure_lusztig_operators

### coxeter-systems.bhr-traversal
kind: method
statement: Enumeration of the elements of a finitely generated W by length: N → W a surjection (bijection onto W for infinite W) listing each element once, reduced words increasing in length; for finite W also by cosets of parabolic subgroups.
as-functor: A chosen enumeration in the sense of 045/046, depending on an order of S.
why: finitely generated: finitely many elements of each length
origin: native
compute: breadth-first on the weak order with canonical (e.g. shortlex) words
engines: Sage: sage.combinat.root_system.weyl_group WeylGroup_permutation.iteration (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_group.html), sage.combinat.root_system.reflection_group_c Iterator.* (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/reflection_group_c.html), sage.combinat.root_system.reflection_group_real RealReflectionGroup.iteration (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/reflection_group_real.html)
formal: new
needs: coxeter-systems.length 046.enumeration
test: numbers of elements of S_4 by length: 1,3,5,6,5,3,1; not: S_4 has 4 elements of length 1.
from: cap:combinatorics.enumeration-and-structures

### coxeter-systems.growth-series
kind: method
statement: For finite S, W(t) = Σ_w t^{ℓ(w)} ∈ Z[[t]] is a rational function, determined by the parabolics: Σ_{J⊆S} (−1)^{|J|} W(t)/W_J(t) = t^{ℓ(w_0)} for finite W and 0 for infinite W. For finite W, W(t) = Π_i (1+t+…+t^{d_i−1}) over the degrees d_i.
as-functor: Invariant of isomorphism of systems; multiplicative on products.
why: finite S: otherwise infinitely many elements have length 1
origin: native
compute: recursion over subsets of S
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ParentMethods.elements_of_length (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html)
formal: lean-categories LeanCategories/Combinatorics/CoxeterPoincare.lean (W(t) for finite W, definition) ; new for the series of infinite W over mathlib PowerSeries, rationality, the parabolic identity and the product over the degrees
needs: coxeter-systems.length coxeter-systems.parabolic-factorization complex-reflection-groups.invariants-and-degrees
test: the infinite dihedral group has (1+t)/(1−t); not: W(1) is finite for infinite W.
from: none
