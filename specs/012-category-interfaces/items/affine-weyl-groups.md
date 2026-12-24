# affine-weyl-groups: Affine and extended affine Weyl groups
objects: For a based finite reduced root datum with finite Weyl group W_0 and coroot lattice Q^∨ (and a lattice Q^∨ ⊆ P' ⊆ coweight lattice): W_a = Q^∨ ⋊ W_0, a Coxeter group with generators s_1..s_n, s_0 = t_{θ^∨}s_θ for irreducible type; and the extended group W_e = P' ⋊ W_0 = W_a ⋊ Ω with Ω ≅ P'/Q^∨. For dual affine types weights and coweights exchange.
morphisms: Isomorphisms of based root data and inclusions P' ⊆ P''.
kind: chosen
paired-with: weyl-groups (W_a as the Weyl group of the affine root datum); affine-weyl-groups.to-weyl-group
equality: Elements: equality of normal forms (translation, finite part); the length extends to W_e with ℓ = 0 on Ω.
forgets-to: affine-weyl-groups.to-weyl-group
parallel-routes: the realizations P'⋊W_0, W_0⋉P', Ω⋉W_a, W_a⋊Ω are one object: cells affine-weyl-groups.realization-isomorphisms, no route is ambiguous

### affine-weyl-groups.to-weyl-group
kind: functor
statement: W_a with its simple reflections is the Weyl group of the affine Cartan matrix; the kernel of W_e → W_0 is the lattice of translations.
as-functor: Functor to weyl-groups; (W_e, {s_0,…,s_n}) is a Coxeter system only when Ω = 1.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.affine_weyl_groups AffineWeylGroups (https://doc.sagemath.org/html/en/reference/categories/sage/categories/affine_weyl_groups.html), sage.combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.affine_weyl (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/extended_affine_weyl_group.html)
formal: new semidirect product of a lattice by RootPairing.weylGroup
needs: weyl-groups.from-root-datum cartan-types.affinization
test: for A1, W_a is infinite dihedral; not: W_a is finite for G2.
from: cat:affine_weyl_groups:AffineWeylGroups cap:combinatorics.enumeration-and-structures

### affine-weyl-groups.translations
kind: map
statement: t: P' → W_e, t_λt_μ = t_{λ+μ}, wt_λw^-1 = t_{wλ}; ℓ(t_λ) = Σ_{α>0}|<λ,α>|, and with s_0 = t_{θ^∨}s_θ, ℓ(t_λw) = Σ_{α>0} |<λ,α> − [w^-1α<0]| (α over positive roots of the finite system).
as-functor: Natural homomorphism of groups; image is normal and self-centralizing, since W_0 acts faithfully.
why: finite W_0: the length formula sums over its positive roots
origin: native
compute: direct
engines: Sage: sage.combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.{lattice, dual_lattice, exp_lattice, exp_dual_lattice, lattice_basis, dual_lattice_basis} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/extended_affine_weyl_group.html), sage.combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.Realizations.ElementMethods.{is_translation, to_translation_left, to_translation_right, length}
formal: new
needs: affine-weyl-groups.to-weyl-group
test: in A1 the translation by α^∨ has length 2; not: translations commute with W_0.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.Realizations.ParentMethods.{from_translation, from_dual_translation} combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.Realizations.ElementMethods.{to_dual_translation_left, to_dual_translation_right}

### affine-weyl-groups.fundamental-group-omega
kind: method
statement: Ω = {w ∈ W_e : ℓ(w) = 0} ≅ P'/Q^∨; it permutes the affine simple reflections, giving an embedding into diagram automorphisms, with image acting simply transitively on special nodes when P' is the full coweight lattice.
as-functor: Functor from pairs (based datum, P') to finite groups with homomorphism to diagram automorphisms.
why: finite: P'/Q^∨ finite for semisimple data; for GL_n it is Z
origin: native
compute: Smith form of the Cartan matrix, minuscule coweights
engines: Sage: sage.combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.fundamental_group (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/extended_affine_weyl_group.html), sage.combinat.root_system.fundamental_group FundamentalGroupOfExtendedAffineWeylGroup (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/fundamental_group.html), sage.combinat.root_system.fundamental_group FundamentalGroupOfExtendedAffineWeylGroup_Class.{action, dual_node, special_nodes, reduced_word}
formal: new
needs: affine-weyl-groups.translations cartan-types.affinization
test: for A_{n-1} with the coweight lattice Ω ≅ Z/n rotates the cycle; not: for E8 Ω is nontrivial.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.fundamental_group * combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.Realizations.ElementMethods.to_fundamental_group combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.Realizations.ParentMethods.from_fundamental

### affine-weyl-groups.realization-isomorphisms
kind: cell
statement: The canonical isomorphisms between the presentations P'⋊W_0, W_0⋉P', Ω⋉W_a and W_a⋊Ω of W_e, and the dual pair P^∨-version for type exchange; all diagrams of these isomorphisms commute.
as-functor: Natural isomorphisms of functors to groups; components are the identity of W_e read in different normal forms.
why: none
origin: native
compute: conversion of normal forms: apply simple reflections along a reduced word
engines: Sage: sage.combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/extended_affine_weyl_group.html), sage.combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.{PW0, W0P, FW, WF, PvW0, W0Pv, PW0_to_WF_func, WF_to_PW0_func}
formal: new from SemidirectProduct
needs: affine-weyl-groups.translations affine-weyl-groups.fundamental-group-omega
test: s_0 = t_{θ^∨}s_θ; not: t_λ ∈ W_a for every coweight λ of A1.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.extended_affine_weyl_group *

### affine-weyl-groups.grassmannian-elements
kind: method
statement: Minimal length representatives of W_a/W_0 (affine Grassmannian elements): w with ℓ(ws_i) > ℓ(w) for i ≠ 0. In type A_{n-1}^(1) they are in bijection with n-cores and with (n-1)-bounded partitions, |bounded partition| = ℓ(w).
as-functor: Bijection of W-sets; for A the map w ↦ core is w·∅ under the action on partitions.
why: none
origin: native
compute: strip descents; core by adding addable i-nodes
engines: Sage: sage.categories.affine_weyl_groups AffineWeylGroups.ElementMethods.{is_affine_grassmannian, affine_grassmannian_to_core, affine_grassmannian_to_partition} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/affine_weyl_groups.html), sage.categories.affine_weyl_groups AffineWeylGroups.ParentMethods.affine_grassmannian_elements_of_given_length, sage.combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.Realizations.ElementMethods.{is_affine_grassmannian, to_affine_grassmannian} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/extended_affine_weyl_group.html)
formal: lean-categories LeanCategories/ForMathlib/Coxeter/Parabolic.lean:348 (minimal coset representatives, existence and uniqueness for any Coxeter system and parabolic subgroup) ; new for the affine Weyl group and the bijections with cores and bounded partitions
needs: coxeter-systems.parabolic-factorization integer-partitions.cores
test: for A2^(1) the numbers by length are 1,1,2,2,3,3; not: each length has exactly one such element in A2^(1).
from: op:affine_weyl_groups:AffineWeylGroups.ElementMethods.affine_grassmannian_to_core op:affine_weyl_groups:AffineWeylGroups.ElementMethods.affine_grassmannian_to_partition op:affine_weyl_groups:AffineWeylGroups.ElementMethods.is_affine_grassmannian op:affine_weyl_groups:AffineWeylGroups.ParentMethods.affine_grassmannian_elements_of_given_length cap:combinatorics.enumeration-and-structures

### affine-weyl-groups.action-on-weights
kind: map
statement: W_e acts on level one weights by affine transformations, on the affine root lattice linearly, on alcoves simply transitively for W_a; alcove walk with folding signs.
as-functor: Action functor; Ω is the stabilizer of the fundamental alcove.
why: none
origin: native
compute: finite composition of affine maps
engines: Sage: sage.combinat.root_system.extended_affine_weyl_group ExtendedAffineWeylGroup_Class.Realizations.ElementMethods.{action, dual_action, action_on_affine_roots, alcove_walk_signs, face_data} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/extended_affine_weyl_group.html)
formal: lean-categories LeanCategories/Algebra/CoxeterAffineSliceData.lean:77 (affine hyperplane of the contragredient representation, a definition without the action theorem) ; new for the level k action, alcoves and dot action
needs: affine-weyl-groups.translations based-root-systems.alcove-geometry
test: s_0 fixes the hyperplane <x,θ> = 1; not: W_a fixes the origin.
from: cap:combinatorics.enumeration-and-structures

### affine-weyl-groups.window-notation
kind: constructor
statement: Type A_{n-1}^(1): bijections w: Z → Z with w(i+n) = w(i)+n and Σ_{i=1}^n (w(i)-i) = 0, given by (w(1),…,w(n)); for the extended group of GL_n the sum is any multiple of n. Types B, C, D, G as subgroups with symmetry conditions.
as-functor: Isomorphism of groups with W_a, natural for the cyclic rotation automorphism.
why: none
origin: native
compute: finite data; composition of windows; Lehmer code, Grassmannian quotient, reduced word by descents
engines: Sage: sage.combinat.affine_permutation AffinePermutationGroup (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/affine_permutation.html), sage.combinat.affine_permutation AffinePermutationTypeA.*, sage.combinat.affine_permutation AffinePermutation.*
formal: new subgroup of Equiv.Perm ℤ
needs: affine-weyl-groups.to-weyl-group
test: [0,2,4] is the window of s_0 for n = 3; not: [1,2,4] is an element for n = 3.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.affine_permutation *
