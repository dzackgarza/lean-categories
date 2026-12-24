# arithmetic-subgroups: Arithmetic subgroups of SL(2,Z)
objects: Subgroups Γ of finite index in SL_2(Z), as subobjects of the group; congruence subgroups are those containing Γ(N) for some N.
morphisms: Inclusions and conjugations by elements of GL_2^+(Q) that map one group into the other; these induce maps of modular curves.
kind: existence
paired-with: a list of coset representatives, a Farey symbol or a permutation triple is chosen data
equality: Equality as subsets of SL_2(Z); conjugacy is weaker.
forgets-to: matrix-groups.matrix-group
parallel-routes: finite index subgroups of the fundamental group of the orbifold SL_2(Z)\H

### arithmetic-subgroups.subgroup
kind: constructor
statement: Γ_0(N), Γ_1(N), Γ(N), Γ_H(N) for H ≤ (Z/N)^×, preimages of subgroups of SL_2(Z/N), and subgroups given by the permutations of the images of S and T or of (S,ST); membership, containment, intersection, whether −I ∈ Γ.
as-functor: Preimage functor from subgroups of SL_2(Z/N), compatible in N.
why: finite index is part of the definition and makes the coset action a finite permutation pair
origin: native
compute: congruences on entries; permutation action for general Γ
engines: Sage: sage.modular.arithgroup.congroup_gamma0 Gamma0_constructor (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup), sage.modular.arithgroup.congroup_gamma1 Gamma1_constructor, sage.modular.arithgroup.congroup_gamma Gamma_constructor, sage.modular.arithgroup.congroup_gammaH GammaH_constructor, sage.modular.arithgroup.congroup_generic CongruenceSubgroup_constructor, sage.modular.arithgroup.arithgroup_perm ArithmeticSubgroup_Permutation, sage.modular.arithgroup.congroup_sl2z SL2Z_class, sage.modular.arithgroup.arithgroup_generic ArithmeticSubgroup.{is_subgroup, is_even}
formal: mathlib CongruenceSubgroup.Gamma0, CongruenceSubgroup.Gamma1, CongruenceSubgroup.Gamma, CongruenceSubgroup.IsCongruenceSubgroup, Subgroup.IsArithmetic (subgroups of GL_2(ℝ)) ; new for Γ_H(N) and subgroups given by permutations
needs: matrix-groups.matrix-group
test: Γ(N) ⊂ Γ_1(N) ⊂ Γ_0(N); not: every subgroup of finite index of SL_2(Z) is a congruence subgroup.
from: cap:recon-arithgroup.documented-source-families; Sage names of the same operation: modular.arithgroup.congroup_* * modular.arithgroup.arithgroup_element * modular.arithgroup.arithgroup_generic *

### arithmetic-subgroups.index-and-cosets
kind: method
statement: Index in SL_2(Z) and in PSL_2(Z), right coset representatives, the permutation representation on cosets, coset graph, normality, quotient; Σ formula [SL_2(Z):Γ_0(N)] = N Π_{p|N}(1+1/p).
as-functor: Finite SL_2(Z)-set of cosets, contravariant equivalence between subgroups with cosets and pointed transitive sets.
why: finite index
origin: native
compute: P^1(Z/N) for Γ_0(N); Todd–Coxeter in general
engines: Sage: sage.modular.arithgroup.arithgroup_generic ArithmeticSubgroup.{index, projective_index, coset_reps, todd_coxeter, is_normal, as_permutation_group} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup), sage.modular.arithgroup.arithgroup_perm ArithmeticSubgroup_Permutation_class.{coset_graph, permutation_action, surgroups}
formal: mathlib Subgroup.index, CongruenceSubgroup.instFiniteIndexGamma0 ; lean-categories LeanCategories/ForMathlib/CosetTable.lean:45 (CosetTable, index_le, finiteIndex) ; new for the index formula of Γ_0(N) and PSL_2
needs: arithmetic-subgroups.subgroup
test: [SL_2(Z):Γ_0(6)] = 12; not: conjugate subgroups in GL_2(Q) are equal when their indices agree.
from: cap:recon-arithgroup.documented-source-families; Sage names of the same operation: modular.arithgroup.arithgroup_perm * modular.arithgroup.congroup *

### arithmetic-subgroups.congruence-test
kind: decision
statement: Whether Γ contains some Γ(M); generalized level N as lcm of cusp widths; if −I ∈ Γ then Γ is congruence iff Γ(N) ⊆ Γ (Wohlfahrt), if −I ∉ Γ iff Γ(2N) ⊆ Γ; congruence closure; Hsu's criterion from permutations; image modulo n.
as-functor: Reflector to the poset of congruence subgroups: the closure is the least congruence subgroup containing Γ.
why: finite index makes both the generalized level and the test finite
origin: native
compute: check Hsu's relations on the permutations of L and R
engines: Sage: sage.modular.arithgroup.arithgroup_generic ArithmeticSubgroup.{is_congruence, generalised_level} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup), sage.modular.arithgroup.arithgroup_perm ArithmeticSubgroup_Permutation_class.congruence_closure, sage.modular.arithgroup.congroup_generic CongruenceSubgroup.image_mod_n
formal: new
needs: arithmetic-subgroups.index-and-cosets
test: Γ_0(11) has generalized level 11 and is congruence, and every subgroup of index less than 7 in PSL_2(Z) is congruence; not: the generalized level N of a noncongruence subgroup satisfies Γ(N) ⊂ Γ.
from: cap:recon-arithgroup.documented-source-families

### arithmetic-subgroups.cusps
kind: method
statement: Γ-orbits on P^1(Q), widths, regular and irregular cusps, equivalence test with a transforming matrix, reduction to a standard representative, cusps of Γ_0(𝔫) over number fields, Galois action on cusps of modular curves.
as-functor: Orbit set functor on inclusion of subgroups.
why: finite index in SL_2(Z) gives finitely many cusps; over number fields finiteness uses the class number
origin: native
compute: extended gcd; double cosets
engines: Sage: sage.modular.cusps {Cusp, Cusps_class} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.cusps Cusp.{is_gamma0_equiv, is_gamma1_equiv, is_gamma_h_equiv, galois_action, apply}, sage.modular.arithgroup.arithgroup_generic ArithmeticSubgroup.{cusps, cusp_width, is_regular_cusp, ncusps, nirregcusps, are_equivalent, reduce_cusp, cusp_data} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup), sage.modular.cusps_nf {NFCusp, NFCusps, number_of_Gamma0_NFCusps}
formal: mathlib IsCusp, CuspOrbits, instFiniteCuspOrbitsOfIsArithmetic, isCusp_SL2Z_iff', Subgroup.strictWidthInfty (width at ∞), Subgroup.IsRegularAtInfty ; lean-categories LeanCategories/ForMathlib/ModularCuspsFiniteIndex.lean:64 (natCard_cuspOrbits_le_index) ; new for representatives, number fields and Galois action
needs: arithmetic-subgroups.index-and-cosets
test: Γ_0(p) has two cusps of widths 1 and p for p prime; not: widths of inequivalent cusps are distinct.
from: cap:modfrm.modular-forms cap:recon-arithgroup.documented-source-families; Sage names of the same operation: modular.cusps * modular.cusps_nf *

### arithmetic-subgroups.elliptic-points-and-genus
kind: method
statement: Numbers ν_2, ν_3 of elliptic points, genus of X(Γ) = 1 + μ/12 − ν_2/4 − ν_3/3 − ν_∞/2 with μ the projective index.
as-functor: Invariants of conjugacy classes; Riemann–Hurwitz for inclusions.
why: compactness of X(Γ) with finite index
origin: native
compute: count fixed cosets of S and ST
engines: Sage: sage.modular.arithgroup.arithgroup_generic ArithmeticSubgroup.{genus, nu2, nu3} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup)
formal: new
needs: arithmetic-subgroups.cusps
test: X_0(11) has genus 1; not: X_0(13) has positive genus.
from: cap:recon-arithgroup.documented-source-families

### arithmetic-subgroups.farey-symbols
kind: method
statement: Farey symbol: a sequence of cusps with side pairings describing a special fundamental polygon; gives independent generators, word problem in them, fundamental domain, reduction of points and cusps.
as-functor: Chosen datum for each group; no functor.
why: finite index gives a finite sided polygon
origin: native
compute: Kulkarni's algorithm
engines: Sage: sage.modular.arithgroup.farey_symbol Farey (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup), sage.modular.arithgroup.farey_symbol Farey.{fractions, pairings, pairing_matrices, word_problem, fundamental_domain, reduce_to_cusp, coset_reps}, sage.modular.arithgroup.arithgroup_generic ArithmeticSubgroup.{generators, gens, farey_symbol}
formal: mathlib ModularGroup.fd, ModularGroup.exists_smul_mem_fd (fundamental domain of SL_2(ℤ) only) ; new for Farey symbols
needs: arithmetic-subgroups.index-and-cosets
test: PSL_2(Z) is the free product of Z/2 and Z/3; not: every Γ is free.
from: cap:recon-arithgroup.documented-source-families; Sage names of the same operation: modular.arithgroup.farey_symbol *

### arithmetic-subgroups.generators-word-problem
kind: decision
statement: Writing an element of SL_2(Z) as a word in S and T (or L and R), reduction of a point of the upper half plane to the fundamental domain, stabilizers.
as-functor: Section of the presentation map from the free group.
why: termination by the Euclidean algorithm on Z
origin: native
compute: continued fraction reduction
engines: Sage: sage.modular.arithgroup.arithgroup_perm {sl2z_word_problem, eval_sl2z_word, word_of_perms} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup), sage.modular.arithgroup.arithgroup_element ArithmeticSubgroupElement.acton
formal: mathlib ModularGroup.exists_smul_mem_fd ; lean-categories ModularGroup.exists_word_mul_colHeight_le_one, ModularGroup.sl2zGenerators ; new for the stabilizers and the words in L and R
needs: arithmetic-subgroups.subgroup
test: S² = (ST)³ in SL_2(Z) for S = [0,−1;1,0], T = [1,1;0,1]; not: the word in S and T is unique without a normal form.
from: cap:recon-arithgroup.documented-source-families

### arithmetic-subgroups.presentations
kind: theorem
statement: For S=[0,−1;1,0], T=[1,1;0,1]: SL_2(ℤ)=⟨S,T | S⁴, (TS)³=S²⟩ ≅ ℤ/4 ∗_{ℤ/2} ℤ/6 with factors generated by S and TS, and PSL_2(ℤ)≅ℤ/2∗ℤ/3. With e=diag(1,−1): GL_2(ℤ)=⟨S,T,e | S⁴, (TS)³=S², e², eSe=S^{−1}, eTe=T^{−1}⟩ ≅ SL_2(ℤ)⋊ℤ/2. The abelianizations are ℤ/12 for SL_2(ℤ) and (ℤ/2)² for GL_2(ℤ).
as-functor: isomorphisms of groups with chosen generators.
why: none
origin: derived arithmetic-subgroups.generators-word-problem presented-groups.presentation 013.amalgam
compute: the word of a matrix by the Euclidean algorithm on its first column
engines: none
formal: lean-categories ModularGroup.sl2zPresentation, ModularGroup.sl2zAmalgamEquiv, LeanCategories.ForMathlib.gl2z_isComplement, LeanCategories/ForMathlib/ModularGroupGLCompleteness.lean:330 (gl2zToGroup_injective_of_sl2z) ; new for PSL_2(ℤ) and the abelianizations
needs: arithmetic-subgroups.generators-word-problem presented-groups.presentation 013.amalgam 013.abelianization
test: S²=(TS)³=−1, eSe=S^{−1}, eTe=T^{−1}. not: SL_2(ℤ) is generated by S and T with the single relation S⁴=1.
from: ; lean-categories #89

### arithmetic-subgroups.degeneracy-cosets
kind: method
statement: Representatives of Γ_0(N)\M_{t}/Γ_0(M) for degeneracy maps of level M | N and t | N/M, Atkin–Lehner matrices, characters of (Z/N)^× modulo H, intermediate groups between Γ_1 and Γ_0.
as-functor: Correspondences between modular curves.
why: finite double coset sets
origin: native
compute: explicit matrices
engines: Sage: sage.modular.arithgroup.congroup {degeneracy_coset_representatives_gamma0, degeneracy_coset_representatives_gamma1} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup), sage.modular.arithgroup.congroup_gammaH GammaH_class.{atkin_lehner_matrix, characters_mod_H, divisor_subgroups}
formal: new
needs: arithmetic-subgroups.index-and-cosets
test: the Fricke matrix [0,−1;N,0] normalizes Γ_0(N); not: it lies in Γ_0(N) for N > 1.
from: cap:recon-arithgroup.documented-source-families
