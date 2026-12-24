# operator-groups: Groups with operators
objects: for a group (or monoid) A: groups N with a homomorphism A→Aut(N) (monoid: A→End(N)), written ^a n
morphisms: homomorphisms with f(^a n)=^a f(n)
kind: both-none
paired-with: none
equality: as in 013; isomorphism as A-groups is finer than as groups
forgets-to: operator-groups.forget-to-groups operator-groups.forget-to-a-sets
parallel-routes: to sets through groups and through A-sets: cell operator-groups.forget-to-a-sets (identity components)

### operator-groups.a-group
kind: constructor
statement: N with ^a(nm)=^an·^am, ^{ab}n=^a(^bn), ^1n=n; functors BA→Grp.
as-functor: group objects in A-sets.
why: none
origin: native
compute: action on generators of A and N
engines: GAP: GroupHomomorphismByImages (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd)
formal: mathlib MulDistribMulAction (the structure; A a monoid), MulDistribMulAction.toMulAut (A a group) ; new for the category
needs: 013.group 074.g-set 024.automorphism-group
test: N⊲G with conjugation. not: G acting on itself by left translation.
from: api:040-A10 leaf:040-r10 api:024-A04 leaf:024-r04

### operator-groups.forget-to-groups
kind: functor
statement: forget the action; evaluation at the point of BA.
as-functor: creates limits and colimits; adjoints by free product and product of copies over A.
why: none
origin: native
compute: all
engines: none
formal: mathlib CategoryTheory.evaluation (at the point of BA, for functors BA → Grp) ; new for the comparison with MulDistribMulAction and the adjoints
needs: operator-groups.a-group 013.group
test: N^{A}→N. not: A-subgroups are all subgroups.
from: ; functor category

### operator-groups.forget-to-a-sets
kind: functor
statement: forget the product; together with operator-groups.forget-to-groups the routes to sets agree.
as-functor: AGrp→A-Set, monadic.
why: none
origin: native
compute: all
engines: none
formal: mathlib MulDistribMulAction
needs: operator-groups.a-group 074.g-set 074.forget-to-sets 013.forget-to-sets
test: orbits on elements of N. not: orbits form a group.
from: ; route comparison

### operator-groups.fixed-points
kind: functor
statement: N^A subgroup; N_A=N/⟨⟨^an·n^{-1}⟩⟩; adjunctions N_A⊣Triv⊣N^A.
as-functor: limit and colimit over BA in Grp.
why: none
origin: derived operator-groups.forget-to-a-sets 074.fixed-points
compute: as 074.fixed-points
engines: none
formal: mathlib FixedPoints.subgroup ; new for the coinvariants N_A of a nonabelian N and the adjunctions
needs: operator-groups.a-group 074.fixed-points 013.quotient
test: conjugation: N^A=Z(N), N_A=N^{ab} for A=N. not: N^A is normal.
from: ; invariants

### operator-groups.semidirect
kind: constructor
statement: N⋊A: pairs with (n,a)(m,b)=(n·^am,ab); 1→N→N⋊A→A→1 split. Opposite convention A⋉N by (a,n)(b,m)=(ab,^{b^{-1}}n·m), isomorphic by (n,a)↦(a,^{a^{-1}}n).
as-functor: AGrp→ extensions of A with chosen homomorphic section, an equivalence; total category in (A,N).
why: none
origin: native
compute: all
engines: GAP: SemidirectProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd) ; Sage: semidirect_product (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: GroupSemidirectProduct, to_opposite (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/group_semidirect_product.py) ; Oscar: semidirect_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/directproducts.jl)
formal: mathlib SemidirectProduct, SemidirectProduct.rightHom, SemidirectProduct.range_inl_eq_ker_rightHom, SemidirectProduct.inr_splitting ; new for the equivalence with split extensions with chosen section as categories
needs: operator-groups.a-group 011.semidirect-product
test: ℤ/3⋊ℤ/2 by inversion is S₃. not: N⋊A≅N×A only for trivial action.
from: cap:groups.semidirect-products-and-kernels cap:groups.core-operations op:groups:Groups.ParentMethods.semidirect_product m:groups:GroupSemidirectProduct m:groups:GroupSemidirectProductElement m:groups:semidirect_product m:groups:opposite_semidirect_product m:groups:to_opposite m:groups:act_to_right m:groups:construction

### operator-groups.semidirect-universal
kind: universal
statement: Hom(N⋊A,G)≅{(f,g): f(^an)=g(a)f(n)g(a)^{-1}}; G=N⋊H iff N⊲G, NH=G,N∩H=1.
as-functor: representability of compatible pairs; BN→BA composite: B(N⋊A) is the Grothendieck construction of BA→Grpd.
why: none
origin: native
compute: all
engines: none
formal: mathlib SemidirectProduct.lift, SemidirectProduct.hom_ext (the bijection of the statement), SemidirectProduct.mulEquivSubgroup (internal characterization)
needs: operator-groups.semidirect 040.complement
test: O(2)=SO(2)⋊ℤ/2. not: (f,g) arbitrary extends.
from: api:013-A13 leaf:013-r13

### operator-groups.crossed-homomorphisms
kind: method
statement: Z^1(A,N)={c: c(ab)=c(a)·^ac(b)} ↔ sections of N⋊A→A; c~c' iff c'(a)=n^{-1}c(a)^an.
as-functor: AGrp→pointed sets.
why: none
origin: native
compute: finitely presented A: values on generators subject to relators
engines: GAP: OneCocycles (https://github.com/gap-system/gap/blob/v4.14.0/lib/onecohom.gd) ; GAP polycyclic: OneCocyclesEX (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/cohom/cohom.gd)
formal: mathlib groupCohomology.IsMulCocycle₁ (commutative N) ; new for a noncommutative N and the sections
needs: operator-groups.semidirect
test: trivial action: Z^1=Hom(A,N). not: Z^1 is a group for nonabelian N.
from: ; Serre

### operator-groups.nonabelian-h1
kind: functor
statement: H^1(A,N)=Z^1/N, pointed set, ↔ isomorphism classes of N-torsors with compatible A-action; for 1→N'→N→N''→1: 1→N'^A→N^A→N''^A→H^1(N')→H^1(N)→H^1(N'') exact as pointed sets.
as-functor: AGrp→Set_*; abelian N gives the usual group.
why: fibres of the maps need twisting: exactness at the base point alone does not give injectivity (truth).
origin: native
compute: finite A,N
engines: none
formal: mathlib groupCohomology.H1 (abelian case) ; new for the pointed set and the exact sequence
needs: operator-groups.crossed-homomorphisms 086.torsor operator-groups.fixed-points
test: H^1(ℤ/2,S₃) trivial action has 2 classes. not: H^1(A,N) is a group for all N.
from: ; Serre, Cohomologie galoisienne I.5

### operator-groups.operator-subgroups
kind: method
statement: A-stable subgroups, A-composition series, Jordan–Hölder for A-groups; characteristic subgroups for A=Aut(N), normal for A=Inn(N).
as-functor: subobjects in AGrp: a sublattice of Sub(N).
why: chain conditions for series (truth).
origin: native
compute: finite N
engines: GAP: InvariantSubgroupsElementaryAbelianGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppclat.gd) ; GAP: NormalSubgroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd)
formal: mathlib Subgroup.Characteristic (A = Aut(N)), CompositionSeries.jordan_holder (for any JordanHolderLattice) ; new for A-stable subgroups and the instance for A-groups
needs: operator-groups.a-group 040.lattice 040.composition-series
test: chief series are composition series for A=Inn. not: stable subgroups are normal.
from: ; Noether
