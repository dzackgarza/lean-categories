# finite-groups: Finite groups
objects: groups with finite carrier
morphisms: group homomorphisms
kind: existence
paired-with: none; a listed carrier is an enumerated set (046) with group structure
equality: elements, subgroups, morphisms and isomorphism are decidable
forgets-to: finite-groups.forget-to-groups finite-semigroups.forget-to-semigroups
parallel-routes: to semigroups through groups and through finite semigroups: cell finite-groups.semigroup-cell (identity components)

### finite-groups.forget-to-groups
kind: functor
statement: full subcategory of Grp closed under subgroups, quotients, extensions and finite limits; not under infinite products or coproducts.
as-functor: replete inclusion.
why: none
origin: native
compute: all
engines: GAP: IsFinite (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd)
formal: mathlib FiniteGrp (the category) ; new for the closure properties
needs: 013.group 013.order
test: a subgroup of a finite group is finite. not: ℤ/2∗ℤ/2 is finite.
from: cat:finite_groups:FiniteGroups

### finite-groups.semigroup-cell
kind: cell
statement: FinGrp→Grp→Semigrp equals FinGrp→FinSemigrp→Semigrp.
as-functor: identity 2-cell.
why: none
origin: derived finite-groups.forget-to-groups 013.forget-to-monoids
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: finite-groups.forget-to-groups 013.forget-to-monoids 012.forget-to-semigroups finite-semigroups.forget-to-semigroups
test: x^{-1}=x^{o(x)-1} in both. not: finite monoids are groups.
from: ; route comparison

### finite-groups.lagrange
kind: theorem
statement: |H| divides |G|, |G|=[G:H]|H|; o(x) divides |G|; x^{|G|}=1.
as-functor: consequence of 040.index.
why: finite G for divisibility in ℕ (truth).
origin: native
compute: all
engines: none
formal: mathlib Subgroup.card_subgroup_dvd_card, Subgroup.card_mul_index, orderOf_dvd_card, pow_card_eq_one
needs: finite-groups.forget-to-groups 040.index
test: orders of subgroups of S₃ are 1,2,3,6. not: each divisor of |A₄| is an order of a subgroup.
from: ; Lagrange

### finite-groups.cauchy
kind: theorem
statement: If a prime p divides |G| there is x with o(x)=p; the number of solutions of x^p=1 is divisible by p.
as-functor: existence statement; x is not natural.
why: p prime: S₃ has no element of order 6 (truth).
origin: native
compute: power of a random element of order divisible by p
engines: none
formal: mathlib exists_prime_orderOf_dvd_card ; new for the number of solutions of x^p=1
needs: finite-groups.lagrange 074.counting
test: S₃ has elements of orders 2 and 3. not: 4 | |V₄| gives an element of order 4.
from: ; Cauchy, McKay

### finite-groups.class-equation
kind: theorem
statement: |G|=|Z(G)|+Σ[G:C_G(x)] over noncentral classes; the number of classes is |{(x,y): xy=yx}|/|G|; for a p-group P≠1, Z(P)≠1.
as-functor: 074.counting for conjugation.
why: none
origin: native
compute: all
engines: none
formal: mathlib Group.nat_card_center_add_sum_card_noncenter_eq_card, card_comm_eq_card_conjClasses_mul_card, ConjClasses.card_carrier, IsPGroup.center_nontrivial
needs: 013.conjugacy-classes 040.centralizer 074.counting
test: 6=1+2+3 for S₃. not: Z(G)≠1 for all solvable G.
from: m:groups:conjugacy_classes op:finite_groups:FiniteGroups.ParentMethods.conjugacy_classes

### finite-groups.sylow
kind: method
statement: For a prime p with |G|=p^a m, p∤m: subgroups of order p^a exist, are conjugate, contain up to conjugacy each p-subgroup; their number n_p divides m and n_p≡1 mod p; N_G(P) is self-normalizing.
as-functor: Core functor G↦Syl_p(G) with transitive G-action; f onto: images of Sylow are Sylow.
why: finite G: ⊕ and free products can have nonconjugate maximal p-subgroups (truth).
origin: native
compute: permutation, pc, matrix groups with stabilizer chain
engines: GAP: SylowSubgroup, SylowSystem (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: sylow_subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: sylow_subgroup (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: sylow_subgroup (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Sylow, Sylow.card_eq_multiplicity, IsPGroup.exists_le_sylow, Sylow.isPretransitive_of_finite, Sylow.card_dvd_index, card_sylow_modEq_one, Sylow.normalizer_normalizer
needs: finite-groups.cauchy 040.conjugate-subgroups 040.normalizer
test: n_2(S₄)=3. not: Sylow subgroups are normal.
from: m:groups:sylow_subgroup

### finite-groups.hall-and-pi
kind: method
statement: For a set π of primes a Hall π-subgroup has π-order and π'-index; for solvable G they exist, are conjugate, contain each π-subgroup up to conjugacy; existence for all π implies solvable. Sylow systems, π-core.
as-functor: as finite-groups.sylow.
why: solvable: A₅ has no subgroup of order 15 (truth).
origin: native
compute: solvable G by pc methods
engines: GAP: HallSubgroup, HallSystem, SylowComplement (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Oscar: hall_subgroup (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/deprecations.jl) ; Oscar: hall_system, sylow_system (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Subgroup.exists_right_complement'_of_coprime (Schur–Zassenhaus: a normal Hall subgroup has a complement) ; new for Hall subgroups of solvable groups, their conjugacy, the converse, Sylow systems and the π-core
needs: finite-groups.sylow 013.is-solvable
test: S₄, π={3}: order 3; π={2,3}: S₄. not: GL₃(𝔽₂) has one class of subgroups of order 24.
from: ; P. Hall

### finite-groups.p-groups
kind: decision
statement: |G|=p^n; then nilpotent, center nontrivial for n≥1, maximal subgroups normal of index p; elementary abelian iff G'G^p=1.
as-functor: full subcategory closed under subgroups, quotients, extensions.
why: none
origin: native
compute: order
engines: GAP: IsPGroup, PrimePGroup, Agemo (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: Omega (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_pgroup, is_elementary_abelian (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: is_pgroup (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib IsPGroup, IsPGroup.iff_card, IsPGroup.isNilpotent, IsPGroup.center_nontrivial, IsPGroup.isCoatom_iff_index_eq_prime, Subgroup.normal_of_index_eq_minFac_card ; new for the criterion of elementary abelian groups
needs: finite-groups.class-equation 013.is-nilpotent
test: D₈ is a 2-group. not: ℤ/6 is a p-group.
from: m:groups:is_p_group m:groups:is_pgroup m:groups:is_elementary_abelian

### finite-groups.normal-p-complement
kind: theorem
statement: Transfer V: G→H/H'; Burnside: if a Sylow P satisfies P⊆Z(N_G(P)), there is N⊲G with G=N⋊P.
as-functor: transfer is a homomorphism for finite index H≤G, natural for conjugation.
why: finite index (truth for the definition as a product).
origin: native
compute: product over a transversal
engines: GAP: MaximalAbelianQuotient (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd)
formal: mathlib MonoidHom.transferSylow
needs: finite-groups.sylow 040.transversal 013.abelianization
test: groups of squarefree order have normal complements for the smallest prime. not: A₄ has a normal 2-complement.
from: ; Mathlib/GroupTheory/Transfer.lean

### finite-groups.monomial-and-cut
kind: decision
statement: M-group: each irreducible complex character is induced from a linear one of a subgroup; implies solvable (Taketa).
as-functor: property on Core; characters are owned by 084-group-modules.
why: finite G for decision (computability).
origin: native
compute: from subgroup classes and the character table
engines: GAP: IsMonomialGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_monomial (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: new
needs: 013.is-solvable 040.subgroup-classes
test: S₄ is monomial. not: SL₂(𝔽₃) is.
from: m:groups:is_monomial

### finite-groups.identification
kind: method
statement: The small-group number (n,i) of G and a group for (n,i); isomorphism with the library group; a structure description string, not a complete invariant.
as-functor: Core(FinGrp)→ℕ×ℕ, injective on isomorphism classes for orders covered; the description string is no invariant: isomorphic groups can give different strings, nonisomorphic groups the same.
why: |G|≤2000, |G|≠1024 and further listed families for availability of the library (computability).
origin: native
compute: covered orders
engines: GAP: StructureDescription (https://github.com/gap-system/gap/blob/v4.14.0/lib/grpnames.gd) ; GAP smallgrp: IdSmallGroup, SmallGroup, IdGroup, NumberSmallGroups (https://github.com/gap-packages/smallgrp/blob/c2d00a80c66e/gap/small.gd) ; Sage: group_id, id (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: structure_description (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/generic.py) ; Oscar: small_group, small_group_identification (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/libraries/smallgroups.jl) ; Oscar: describe (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: new
needs: 013.isomorphism
test: S₃=(6,1). not: equal description strings imply isomorphic groups ((20,1) and (20,3) both give "C5 : C4").
from: m:groups:gap_small_group m:groups:group_id m:groups:id m:groups:structure_description m:groups:SmallPermutationGroup

### finite-groups.simple-factors-and-recognition
kind: method
statement: Composition factors named by the classification of finite simple groups; the CFSG isomorphism type is determined by the order except |A₈|=|L₃(4)| and |B_n(q)|=|C_n(q)|, q odd, n≥3.
as-functor: Core→multisets of types.
why: finite (truth).
origin: native
compute: constructive recognition for permutation and matrix groups
engines: GAP: IsomorphismTypeInfoFiniteSimpleGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; GAP: CompositionSeries (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Oscar: composition_series (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl) ; Sage: isomorphism_type_info_simple_group (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: new
needs: 040.composition-series 013.is-simple
test: order 60 gives A₅. not: order 20160 determines the simple group.
from: m:groups:isomorphism_type_info_simple_group

### finite-groups.subgroup-lattice
kind: method
statement: Classes of subgroups with inclusions, Möbius function μ(H,G), number of generating k-tuples φ_k(G)=Σμ(H,G)|H|^k.
as-functor: Core→finite posets with action.
why: none
origin: native
compute: small orders; libraries of tables of marks
engines: GAP: LatticeSubgroups, EulerianFunction (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: MoebiusTom (https://github.com/gap-system/gap/blob/v4.14.0/lib/tom.gd) ; Sage: subgroups (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib IncidenceAlgebra.mu (Möbius function of a locally finite order, to apply to the lattice of subgroups) ; new for classes of subgroups and for the number of generating tuples
needs: 040.subgroup-classes 074.burnside-ring 008.poset
test: φ_2(S₃)=18. not: the lattice determines G.
from: m:groups:subgroups m:groups:conjugacy_classes_subgroups

### finite-groups.minimal-permutation-degree
kind: method
statement: μ(G)=least |X| with a faithful G-set; minimum of Σ[G:H_i] with ⋂core(H_i)=1.
as-functor: Core→ℕ; μ(H)≤μ(G) for subgroups.
why: finite G (truth for finite value).
origin: native
compute: small G via subgroup classes; heuristics otherwise
engines: GAP: MinimalFaithfulPermutationDegree (https://github.com/gap-system/gap/blob/v4.14.0/lib/grplatt.gd) ; GAP: SmallerDegreePermutationRepresentation (https://github.com/gap-system/gap/blob/v4.14.0/lib/factgrp.gd) ; GAP: IsomorphismPermGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Oscar: isomorphism (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl)
formal: new
needs: 040.subgroup-classes 074.kernel-and-faithful
test: μ(Q₈)=8. not: μ(G/N)≤μ(G) for all N.
from: m:groups:as_permutation_group

### finite-groups.representations-by-subgroups
kind: comparison
statement: Isomorphic copies of G as permutation, pc (solvable), presented, matrix or table group; each is a functor from its data category to FinGrp that is essentially surjective on the stated subcategory.
as-functor: equivalence between data categories and FinGrp, FinSolv.
why: solvable for pc (truth).
origin: native
compute: all
engines: GAP: IsomorphismPermGroup, IsomorphismPcGroup, IsomorphismFpGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Oscar: isomorphism (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl)
formal: mathlib Equiv.Perm.subgroupOfMulAction (a faithful action as a subgroup of permutations), PresentedGroup (presentations) ; new for the functors from data categories, for pc, matrix and table groups
needs: 013.cayley-theorem polycyclic-groups.pc-group permutation-groups.permutation-group presented-groups.presentation-from-group
test: S₄ has all of them. not: A₅ has a pc copy.
from: cap:groups.libgap-adapters m:groups:FiniteGroup
