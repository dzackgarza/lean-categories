# 024-core-groups: Groups and isomorphisms
objects: groups
morphisms: group isomorphisms
kind: both-none
paired-with: none
equality: morphisms: on generators; objects: equality is not used, isomorphism is existence of a morphism
forgets-to: 024.inclusion
parallel-routes: from Core(Grp) to Grp through 024.inclusion and 024.automorphism-group: two functors 024.inclusion 024.automorphism-group

### 024.isomorphism
kind: constructor
statement: e: G→H bijective homomorphism with e^{-1}; composition and inverses.
as-functor: morphisms of the maximal subgroupoid of Grp.
why: none
origin: native
compute: verify on generators and relations both ways
engines: GAP: IsBijective (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd) ; GAP: InverseGeneralMapping (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd) ; Sage: isomorphism_to (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib MulEquiv.symm
needs: 013.homomorphism
test: the inverse of a bijective homomorphism is one. not: each bijection is.
from: api:024-A01 leaf:024-r01 api:024-A04 leaf:024-r04 api:013-A07 leaf:013-r07

### 024.inclusion
kind: functor
statement: Core(Grp)→Grp, identity on objects.
as-functor: faithful and conservative; every functor from a groupoid to Grp factors uniquely through it.
why: none
origin: native
compute: all
engines: none
formal: mathlib CategoryTheory.Core.inclusion
needs: 024.isomorphism 013.group
test: functor Z lives on Core(Grp). not: it is full.
from: api:024-A01 leaf:024-r01

### 024.automorphism-group
kind: functor
statement: Aut(G) with composition; for e: G≅H, a↦eae^{-1}.
as-functor: Core(Grp)→Grp.
why: finite, finitely generated abelian, free of finite rank or polycyclic G for generators (computability).
origin: native
compute: finite: lifting along characteristic series, permutation representation; p-groups: orbit-stabilizer on p-covers; ℤ^n: GL_n(ℤ)
engines: GAP: AutomorphismGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/morpheus.gd) ; GAP: GeneratorsOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: automorphism_group (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_gap.py) ; Oscar: automorphism_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/abelian_aut.jl) ; GAP autpgrp: AutomorphismGroupPGroup (https://github.com/gap-packages/autpgrp/blob/d755af3d16da/gap/autos.gd)
formal: mathlib MulAut
needs: 024.isomorphism 012.endomorphism-monoid
test: Aut((ℤ/2)²)≅S₃. not: Aut extends to a functor on Grp by f↦Aut(f).
from: api:024-A02 leaf:024-r02 api:024-A05 leaf:024-r05 api:024-A06 leaf:024-r06 api:013-A07 leaf:013-r07 m:groups:automorphism_group cap:groups.abelian-dual-and-automorphisms

### 024.endomorphism-monoid
kind: functor
statement: End(G) with composition; Aut(G)=End(G)^×; conjugation functoriality.
as-functor: Core(Grp)→Mon; canonical isomorphism 012.units∘End≅Aut.
why: finite G for listing (computability).
origin: native
compute: finite; finitely generated abelian: a ring of integer matrices modulo relations
engines: GAP: AllHomomorphismClasses (https://github.com/gap-system/gap/blob/v4.14.0/lib/teaching.g)
formal: mathlib CategoryTheory.Aut.unitsEndEquivAut
needs: 024.automorphism-group 012.units 012.endomorphism-monoid
test: |End(ℤ/6)|=6,|Aut|=2. not: End(S₃) is a group.
from: api:024-A02 leaf:024-r02 api:024-A03 leaf:024-r03

### 024.inner-automorphisms
kind: universal
statement: 1→Z(G)→G→Aut(G)→Out(G)→1 exact; Inn(G)≅G/Z(G) normal in Aut(G); a c_g a^{-1}=c_{a(g)}.
as-functor: Core(Grp)→exact sequences; (G→Aut G) is a crossed module.
why: none
origin: native
compute: as 024.automorphism-group
engines: GAP: InnerAutomorphismsAutomorphismGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/morpheus.gd) ; GAP: InnerAutomorphism, IsInnerAutomorphism (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd) ; Oscar: inner_automorphism_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl)
formal: mathlib MulAut.conj (with values in the automorphisms) ; new for Out(G) and the exact sequence
needs: 024.automorphism-group 013.conjugation 040.center
test: Out(S₃)=1. not: Out(S₆)=1.
from: api:024-A05 leaf:024-r05

### 024.iso-bitorsor
kind: method
statement: Iso(G,H) with free transitive actions of Aut(H) and Aut(G) if nonempty.
as-functor: Core(Grp)^op×Core(Grp)→Set.
why: none
origin: derived 024.inclusion 086.iso-bitorsor
compute: one isomorphism times a listed Aut(G)
engines: GAP: IsomorphismGroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/morpheus.gd)
formal: mathlib MulEquiv.trans
needs: 024.automorphism-group 013.isomorphism 086.iso-bitorsor
test: |Iso(V₄,V₄)|=6. not: Iso(G,H) has a preferred point.
from: api:024-A05 leaf:024-r05

### 024.center-functor
kind: functor
statement: G↦(Z(G)↪G) on isomorphisms.
as-functor: Core(Grp)→Sub(Grp).
why: none
origin: derived 024.inclusion 040.center
compute: as 040.center
engines: none
formal: mathlib Subgroup.centerCongr (the map on one isomorphism) ; new for the functor
needs: 040.center
test: e(Z(G))=Z(H). not: it extends to all homomorphisms.
from: api:024-A03 leaf:024-r03

### 024.holomorph
kind: constructor
statement: Hol(G)=G⋊Aut(G), equal to the normalizer of the left regular image in Sym(U(G)).
as-functor: Core(Grp)→Grp; G↪Hol(G) natural.
why: finite G for listing (computability).
origin: derived 024.automorphism-group operator-groups.semidirect
compute: finite
engines: GAP: SemidirectProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd) ; Sage: holomorph (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: lean-categories LeanCategories/Algebra/GroupTheory.lean:63 (holomorph, the semidirect product) ; mathlib SemidirectProduct ; new for the equality with the normalizer of the left regular image
needs: 024.automorphism-group operator-groups.semidirect
test: Hol(ℤ/3)≅S₃. not: |Hol(ℤ/4)|=4.
from: op:groups:Groups.ParentMethods.holomorph m:groups:holomorph

### 024.fixed-and-orbits-of-automorphisms
kind: method
statement: For A≤Aut(G): fixed subgroup G^A, A-orbits on U(G), on Sub(G) and Cl(G), and induced maps A→Aut(N), A→Aut(G/N) for A-stable normal N, with kernels and images.
as-functor: G as an A-group: operator-groups.
why: finite G or generators of the needed stabilizers (computability).
origin: native
compute: finite; finite quadratic modules
engines: GAP: Orbits, Stabilizer (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; GAP: InducedAutomorphism (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppclat.gd) ; Oscar: restrict_automorphism_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/abelian_aut.jl) ; Oscar: induced_automorphism (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl)
formal: mathlib MulAut.applyMulDistribMulAction, FixedPoints.subgroup, MulAction.orbitRel, Subgroup.pointwiseMulAction (action on Sub(G)), MulAut.characteristic (restriction to a characteristic subgroup), QuotientGroup.congr ; new for A-stable normal subgroups that are not characteristic and for the action on Cl(G)
needs: 024.automorphism-group 074.orbits operator-groups.a-group
test: Aut(V₄) has 2 orbits on V₄. not: G^A is normal in G.
from: api:024-A04 leaf:024-r04 api:024-A06 leaf:024-r06
