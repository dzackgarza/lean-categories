# 074-group-actions-sets: Sets with group action
objects: for a fixed group G: pairs (X,ρ) with ρ: G→Sym(X), written gx, 1x=x and (gh)x=g(hx); equivalently functors BG→Set
morphisms: f: X→Y with f(gx)=g f(x)
kind: both-none
paired-with: none; for a faithful finite action with G⊆Sym(X) see permutation-groups
equality: points: equality in X; same orbit is 074.orbits equality; morphisms: on orbit representatives; isomorphism: stabilizers up to conjugacy with multiplicity
forgets-to: 074.forget-to-sets 074.orbits 074.fixed-points
parallel-routes: to sets by underlying set, orbits and fixed points: two functors 074.forget-to-sets 074.orbits, and 074.fixed-points as a third; the natural maps X^G→X→G\X compare them and are not invertible

### 074.g-set
kind: constructor
statement: A set X with ρ: G→Sym(X), or a map G×X→X with the two laws. A right action x·g gives a left one by gx=x·g^{-1}.
as-functor: Fun(BG,Set); the total category over Grp has morphisms (q,f) with f(gx)=q(g)f(x).
why: none
origin: native
compute: ρ on generators of G, checked on relators
engines: GAP: ActionHomomorphism, ExternalSet (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: PermutationGroup_action (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: gset (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Brueckner.jl)
formal: mathlib MulAction.toPermHom ; Action.functorCategoryEquivalence
needs: 013.delooping 012.action
test: conjugation makes U(G) a G-set. not: gx=x·g for a right action of S₃ is a left action.
from: op:action:Action.act op:action:Action.actor op:action:Action.codomain op:action:Action.domain op:action:Action.is_left op:action:Action.left_domain op:action:Action.operation op:action:Action.right_domain op:action:InverseAction.codomain op:action:PrecomposedAction.codomain op:action:PrecomposedAction.domain op:action:PrecomposedAction.left_precomposition op:action:PrecomposedAction.right_precomposition api:074-A01 leaf:074-r01 api:013-A18 leaf:013-r18 cat:g_sets:GSets m:groups:PermutationGroup_action m:groups:act_to_right cap:groups.permutation-group

### 074.forget-to-sets
kind: functor
statement: (X,ρ)↦X; creates all limits and colimits, conservative, monadic and comonadic.
as-functor: G-Set→Set, equals restriction along 1→G; has both adjoints.
why: none
origin: native
compute: all
engines: none
formal: mathlib Action.forget
needs: 074.g-set 001.limit 001.colimit
test: a bijective equivariant map is an isomorphism. not: isomorphic underlying sets give isomorphic G-sets.
from: api:074-A04 leaf:074-r04

### 074.free
kind: universal
statement: F(S)=U(G)×S with g(h,s)=(gh,s); unit s↦(1,s), counit (g,x)↦gx.
as-functor: left adjoint of 074.forget-to-sets.
why: none
origin: native
compute: all
engines: none
formal: new
needs: 074.forget-to-sets
test: Hom_G(G,X)≅X by f↦f(1). not: each G-set is free.
from: api:074-A03 leaf:074-r03

### 074.cofree
kind: universal
statement: C(S)=Map(U(G),S) with (gφ)(h)=φ(hg); unit x↦(h↦hx), counit φ↦φ(1).
as-functor: right adjoint of 074.forget-to-sets.
why: finite G,S for listing (computability).
origin: native
compute: values φ(h) for given h
engines: none
formal: new ; mathlib arrowAction (the action (gφ)(h)=φ(g⁻¹h) on maps G→X; the item's convention by h↦h⁻¹)
needs: 074.forget-to-sets
test: Hom_G(X,C(S))≅Map(X,S). not: (gφ)(h)=φ(gh) is a left action for S₃.
from: api:074-A03 leaf:074-r03

### 074.regular-action
kind: method
statement: G on U(G) by left translation, by gx=xg^{-1}, and by conjugation; G×G on U(G) by (g,h)x=gxh^{-1}.
as-functor: left and conjugation actions are functors from Grp to the total category of actions.
why: none
origin: native
compute: all
engines: GAP: RegularActionHomomorphism (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd) ; GAP: OnLeftInverse, OnRight, OnPoints (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Oscar: regular_action_homomorphism (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/action.jl)
formal: mathlib Action.leftRegular, ConjAct ; new for the action of G×G
needs: 074.free 013.conjugation
test: left translation is free and transitive. not: conjugation is transitive for G≠1.
from: api:074-A03 leaf:074-r03 m:groups:is_regular ; action-library conventions

### 074.trivial-action
kind: functor
statement: Triv(S)=S with gs=s; the full subcategory of G-sets fixed pointwise.
as-functor: Set→G-Set with 074.orbits ⊣ Triv ⊣ 074.fixed-points.
why: none
origin: native
compute: all
engines: none
formal: mathlib Action.trivial (on objects) ; new for the functor and its image
needs: 074.g-set
test: Hom_G(Triv S,X)=Map(S,X^G). not: Triv(G) is the regular G-set.
from: api:074-A02 leaf:074-r02

### 074.orbits
kind: universal
statement: Gx={gx}; X→G\X quotient by y∈Gx; an invariant map X→S factors uniquely; π₀ of the action groupoid.
as-functor: G-Set→Set, left adjoint of 074.trivial-action, equals colim over BG; for (q,f) in the total category functorial too.
why: finite orbits for termination: the orbit relation of a finitely generated group on ℕ can be undecidable (computability).
origin: native
compute: breadth-first search with Schreier vector on generators; canonical forms
engines: GAP: Orbit, Orbits, OrbitsDomain, OrbitLength (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: orbit, orbits (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: orbit, orbits (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: orbit (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl) ; Oscar: orbits (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Brueckner.jl)
formal: mathlib MulAction.orbitRel.Quotient
needs: 074.trivial-action 001.quotient
test: ⟨(12)(34)⟩ on 4 points has 2 orbits. not: G\(X×Y)=G\X×G\Y.
from: api:074-A02 leaf:074-r02 api:013-A18 leaf:013-r18 m:groups:orbit m:groups:orbits cap:groups.orbit

### 074.fixed-points
kind: functor
statement: X^G={x: gx=x ∀g}, X^H for H≤G; X^H≅Hom_G(G/H,X); N_G(H)/H acts on X^H.
as-functor: right adjoint of 074.trivial-action, limit over BG.
why: none
origin: native
compute: test on generators; finite X or solving equations for linear actions
engines: Sage: fixed_points (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; GAP: Orbits (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd)
formal: mathlib MulAction.fixedPoints ; new for Hom_G(G/H,X) and the action of N_G(H)/H
needs: 074.trivial-action 074.cosets-as-g-sets
test: conjugation: U(G)^G=Z(G). not: X^G≠∅ for each nonempty X.
from: api:074-A02 leaf:074-r02 m:groups:fixed_points

### 074.limits-colimits
kind: theorem
statement: Products with diagonal action, equalizers, disjoint unions, coequalizers, all lifted uniquely from Set; images and quotients by G-stable equivalence relations.
as-functor: created by 074.forget-to-sets.
why: none
origin: derived 074.forget-to-sets 001.limit
compute: as 001
engines: GAP: Orbits, OnTuples, OnSets, OnPairs (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd)
formal: mathlib Action.hasLimitsOfShape
needs: 074.forget-to-sets 001.limit 001.colimit
test: G/H×G/K has orbits ↔ H\G/K. not: products of transitive G-sets are transitive.
from: api:074-A04 leaf:074-r04

### 074.exponential-and-subobjects
kind: universal
statement: Y^X with (gφ)(x)=gφ(g^{-1}x) is the internal hom; subobjects are stable subsets, a Boolean algebra; Ω={0,1} trivial.
as-functor: G-Set is a Boolean topos.
why: finite X,Y for listing (computability).
origin: native
compute: finite
engines: none
formal: mathlib Action.functorCategoryEquivalence (reduction to a functor category) ; new for the formulas
needs: 074.limits-colimits
test: (Y^X)^G=Hom_G(X,Y). not: the axiom of choice holds in it (G→1 has no section for G≠1).
from: ; presheaf topos on BG

### 074.restriction
kind: universal
statement: q^*: G-Set→H-Set for q: H→G; left adjoint q_!X=G×_H X=(G×X)/((gq(h),x)~(g,hx)); right adjoint q_*X=Hom_H(G,X).
as-functor: contravariant pseudofunctor Grp→Cat with strict composition; preserves limits and colimits.
why: finite index of q(H) for finite q_!X (truth).
origin: native
compute: all for q^*; induction by a transversal
engines: GAP: RestrictedPerm (https://github.com/gap-system/gap/blob/v4.14.0/lib/memory.gi)
formal: mathlib Action.res ; new for the two adjoints
needs: 074.g-set 074.orbits
test: Ind of a point from H is G/H. not: q^*(G/H) for q: 1→G determines H.
from: api:074-A01 leaf:074-r01 api:074-A05 leaf:074-r05

### 074.stabilizer
kind: method
statement: G_x={g: gx=x}≤G; G_{gx}=gG_xg^{-1}; for a subset Y: setwise {g: gY=Y} and pointwise ⋂G_y; for tuples ⋂.
as-functor: functor from the action groupoid to groups: x↦Aut(x), arrows by conjugation.
why: finite orbit gives Schreier generators; finite X for setwise (computability).
origin: native
compute: Schreier generators; backtrack for sets, partitions, matrices, graphs
engines: GAP: Stabilizer, StabilizerPcgs (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: stabilizer (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: stabilizer (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: stabilizer (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/abelian_aut.jl)
formal: mathlib MulAction.stabilizer
needs: 074.g-set 040.subgroup
test: G_1 in S₄ is Sym({2,3,4}). not: G_x=G_{gx}.
from: api:013-A18 leaf:013-r18 m:groups:stabilizer cap:groups.stabilizer

### 074.orbit-stabilizer
kind: theorem
statement: G/G_x≅Gx, gG_x↦gx, equivariant; |Gx|=[G:G_x]; X≅⊔_{reps}G/G_x.
as-functor: every G-set is a coproduct of transitive ones; the choice of points is data.
why: none
origin: native
compute: finite orbits
engines: GAP: OrbitStabilizer, OrbitStabilizerAlgorithm (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd)
formal: mathlib MulAction.orbitEquivQuotientStabilizer
needs: 074.orbits 074.stabilizer 040.cosets
test: |S₄·1|=24/6. not: |Gx| divides |X|.
from: api:013-A18 leaf:013-r18 api:074-A04 leaf:074-r04 m:groups:cardinality

### 074.transporter
kind: method
statement: T(x,y)={g: gx=y}, empty or gG_x=G_yg; is y∈Gx, with g as witness.
as-functor: Hom-functor of the action groupoid.
why: as 074.orbits.
origin: native
compute: trace back in the Schreier tree; backtrack for subsets
engines: GAP: RepresentativeAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: representative_action (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: orbit_rep (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: is_conjugate_with_data (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib MulAction.mem_orbit_iff
needs: 074.stabilizer
test: (13)∈T(1,3). not: T(x,y) is a subgroup for x≠y.
from: api:013-A18 leaf:013-r18 api:040-A09 leaf:040-r09 m:groups:representative_action

### 074.canonical-representative
kind: method
statement: A section c: G\X→X together with a map x↦g_x with g_x x=c(Gx); a canonical form algorithm computes c without listing the orbit.
as-functor: chosen data; not natural in X.
why: a total order or partition refinement on finite structures (computability).
origin: native
compute: least image of a set; graphs and codes; Hermite form for GL_n(ℤ) acting on matrices
engines: Sage: canonical_relabeling (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/partn_ref/refinement_binary.pyx)
formal: mathlib MulAction.orbitRel, Quotient.out (a chosen section) ; new for the transporting elements
needs: 074.orbits 074.transporter 009.linear-order
test: the least vector for S_n on ℕ^n is the sorted one. not: c is equivariant for the given action.
from: m:groups:canonical_form cap:groups.partition-refinement

### 074.kernel-and-faithful
kind: decision
statement: ker ρ=⋂G_x; faithful iff ker ρ=1; the image in Sym(X).
as-functor: 013.kernel of ρ.
why: none
origin: derived 074.g-set 013.kernel
compute: finite: kernel by stabilizer chain
engines: GAP: Kernel (https://github.com/gap-system/gap/blob/v4.14.0/lib/overload.g) ; GAP: ActionHomomorphism (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Oscar: action_homomorphism (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl) ; Oscar: is_semiregular (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/gsets.jl)
formal: mathlib MulAction.toPermHom, FaithfulSMul, MulAction.toPerm_injective, Subgroup.normalCore_eq_ker (transitive case G/H) ; new for ker ρ=⋂G_x in general
needs: 013.kernel 074.stabilizer
test: S₄ on 3 pairings of 4 points has kernel V₄. not: transitive actions are faithful.
from: ; action homomorphisms

### 074.transitivity
kind: decision
statement: Transitive: one orbit (X≠∅); k-transitive: transitive on injective k-tuples; free: G_x=1 all x; semiregular = free; regular = free and transitive; rank = number of orbits on X×X.
as-functor: properties invariant under isomorphism in the total category.
why: none
origin: native
compute: finite X
engines: GAP: IsTransitive, Transitivity (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctblfuns.gd) ; GAP: IsSemiRegular, IsRegular, RankAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: is_transitive, is_semi_regular, is_regular (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: is_transitive (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GaloisGrp/src/Solve.jl) ; Oscar: transitivity, is_regular (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/gsets.jl)
formal: mathlib MulAction.IsPretransitive ; MulAction.IsMultiplyPretransitive
needs: 074.orbits 074.stabilizer
test: A₅ is 3-transitive on 5 points. not: transitive implies 2-transitive (C₄ on 4 points).
from: m:groups:is_transitive m:groups:is_semi_regular m:groups:is_regular

### 074.blocks-and-primitivity
kind: method
statement: Block B: gB=B or gB∩B=∅; for transitive X with point x, block systems ↔ subgroups G_x≤H≤G ↔ equivariant quotients. Primitive: transitive, |X|≥2, and only trivial blocks; iff G_x is a maximal subgroup.
as-functor: quotient objects of X in transitive G-sets.
why: finite X (computability).
origin: native
compute: finite: union-find from a pair
engines: GAP: Blocks, MaximalBlocks, IsPrimitive (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; GAP: AllBlocks (https://github.com/gap-system/gap/blob/v4.14.0/lib/grpperm.gd) ; Sage: blocks_all, is_primitive (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: minimal_block, is_primitive (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: all_blocks, is_primitive (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/gsets.jl)
formal: mathlib MulAction.IsBlock ; MulAction.IsPreprimitive
needs: 074.transitivity 040.maximal-and-minimal
test: C₄ on 4 points has the block system {1,3},{2,4}. not: primitive implies 2-transitive (C₃).
from: m:groups:blocks_all m:groups:is_primitive

### 074.cosets-as-g-sets
kind: comparison
statement: Hom_G(G/H,G/K)≅{gK: H⊆gKg^{-1}}; G/H≅G/K iff H~K; the orbit category; Aut_G(G/H)≅N_G(H)/H.
as-functor: Sub(G) with conjugation → transitive G-sets, equivalence on isomorphism classes.
why: none
origin: native
compute: as 040
engines: GAP: FactorCosetAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/factgrp.gd)
formal: mathlib MulAction.ofQuotientStabilizer ; new for the maps between coset spaces and the orbit category
needs: 074.orbit-stabilizer 040.cosets 040.normalizer
test: Aut_G(G/1)≅G. not: G/H≅G/K whenever |H|=|K|.
from: ; tom Dieck

### 074.classification
kind: decision
statement: X≅Y iff for every conjugacy class of subgroups (H) the sets of orbits of type G/H in X and in Y have the same cardinality. For finite G and finite X, Y equivalently |X^H|=|Y^H| for all H≤G (Burnside). Aut_G(⊔_{i∈I}G/H) is the unrestricted wreath product of N_G(H)/H by Sym(I).
as-functor: complete invariant Core(G-Set)→{functions from classes of subgroups to cardinals}.
why: finite X, Y for the mark criterion: for G=C₂ the sets ℕ×G/G and G/1⊔(ℕ×G/G) have equal infinite marks and are not isomorphic (truth). Representatives and bijections for infinitely many orbits: choice.
origin: derived 074.orbit-stabilizer 074.cosets-as-g-sets
compute: finite X, Y: orbits, stabilizers and conjugacy tests; an isomorphism is assembled from representatives with equal stabilizers
engines: none
formal: new
needs: 074.orbit-stabilizer 074.cosets-as-g-sets 074.fixed-points
test: for the Klein four-group V the sets of cosets of its three subgroups of order 2 are pairwise non-isomorphic. not: equal permutation characters imply X≅Y (V acting on ⊔_{|H|=2}V/H and on V/1⊔V/V⊔V/V).
from: ; Burnside, theorem on marks; GAP manual, Tables of Marks

### 074.counting
kind: theorem
statement: |G||G\X|=Σ_g|X^g|; for a finite p-group |X^G|≡|X| mod p; class formula |X|=Σ[G:G_x].
as-functor: permutation character computation.
why: finite G,X (truth: cardinal arithmetic loses the division).
origin: native
compute: sum over conjugacy classes
engines: none
formal: mathlib MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group, IsPGroup.card_modEq_card_fixedPoints, MulAction.card_eq_sum_card_group_div_card_stabilizer
needs: 074.orbits 074.fixed-points 013.conjugacy-classes
test: 2-colourings of 4 beads under C₄: 6. not: |G\X|=|X|/|G| for all actions.
from: ; Mathlib/GroupTheory/GroupAction/Quotient.lean

### 074.burnside-ring
kind: method
statement: For finite G: A(G)=group completion of finite G-sets under ⊔, with ×; basis G/H over classes of H; marks φ_K(X)=|X^K| embed A(G) in ℤ^{classes}; table of marks.
as-functor: contravariant functor by restriction, covariant by induction.
why: finite G and finite sets: infinite sets make the group completion trivial (truth).
origin: native
compute: finite G with known subgroup classes
engines: GAP: TableOfMarks, MarksTom, MatTom (https://github.com/gap-system/gap/blob/v4.14.0/lib/tom.gd)
formal: new
needs: 074.cosets-as-g-sets 021.grothendieck-group 040.subgroup-classes
test: C₂: marks (2,0),(1,1). not: A(G) is generated by G/1 as an additive group for G≠1.
from: ; Burnside; tom Dieck

### 074.action-groupoid
kind: comparison
statement: X//G: objects X, arrows (g,x): x→gx; π₀=G\X, Aut(x)=G_x; X//G≃⊔BG_x; coverings of BG ↔ G-sets.
as-functor: G-Set→groupoids over BG, equivalence onto discrete opfibrations.
why: none
origin: native
compute: all
engines: none
formal: mathlib CategoryTheory.ActionCategory, CategoryTheory.ActionCategory.instGroupoid, CategoryTheory.ActionCategory.stabilizerIsoEnd ; new for X//G≃⊔BG_x and the equivalence with discrete opfibrations over BG
needs: 074.stabilizer 074.orbits 013.delooping
test: G acting on a point gives BG. not: X//G≃G\X for nonfree actions.
from: api:013-A18 leaf:013-r18
