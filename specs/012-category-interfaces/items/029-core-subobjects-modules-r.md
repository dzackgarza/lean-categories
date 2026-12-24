# 029-core-subobjects-modules-r: Submodules up to isomorphism of pairs
objects: pairs (S in M), as in 028.
morphisms: isomorphisms E:M->N with E(S)=T; the isomorphism S->T is its restriction. This is the core groupoid of Subobjects(Mod_R).
kind: both-none
paired-with: none
equality: three relations. S=T in M (028.equality); S and T in one orbit of Aut(M) (029.relative-position); S isomorphic to T as modules, or M/S to M/T, which are weaker. 2Z^2 and Z(1,0)+4Z(0,1) in Z^2 are isomorphic as modules and not in one orbit.
forgets-to: 029.domain, 029.ambient, 029.quotient (to 030), 029.forget
parallel-routes: Core(Sub) -> Core(Mod_R) in three ways S, M, M/S: `two functors 029.domain 029.ambient` and `two functors 029.domain 029.quotient`; invariants of a pair must say which one they use.

### 029.isomorphism
kind: constructor
statement: From an isomorphism E:M->N with E(S)=T the arrow (E|_S,E):(S in M)->(T in N). Its inverse is E^{-1}.
as-functor: Arrows of Core(Subobjects(Mod_R)). Over id_M there is exactly one, if S=T, and none otherwise.
why: none
origin: native
compute: E(S)=T is 028.equality after 028.map.
engines: none
formal: mathlib CategoryTheory.Core
needs: 028.submodule 028.map 028.equality 030.isomorphism
test: The swap carries Z x 0 to 0 x Z in Z^2. not: an isomorphism S->T of modules extends to M (2Z=Z in Z).
from: api:029-A01 leaf:029-r01 api:029-A02 leaf:029-r02 ; Mathlib, the declaration under formal

### 029.domain
kind: functor
statement: (S in M)|->S, (E|_S,E)|->E|_S.
as-functor: Core of 028.domain: Core(Subobjects(Mod_R))->Core(Mod_R).
why: none
origin: derived 028.domain
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.core
needs: 028.domain 029.isomorphism
test: It sends 2Z in Z to a module isomorphic to Z. not: it is faithful (0 in Z has automorphism -1 over id_0).
from: ; Mathlib, the declaration under formal

### 029.ambient
kind: functor
statement: (S in M)|->M; faithful. The fibre over M is the set Sub(M) with the action of Aut(M).
as-functor: Core of 028.ambient; a discrete fibration of groupoids, so equivalent to the action groupoid of Aut(M) on Sub(M), summed over isomorphism classes of M.
why: none
origin: derived 028.ambient
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.core
needs: 028.ambient 029.isomorphism
test: Aut(Z)={1,-1} acts trivially on Sub(Z). not: every automorphism of M preserves S.
from: ; Mathlib, the declaration under formal

### 029.quotient
kind: functor
statement: (S in M)|->M/S, E|->induced isomorphism.
as-functor: Core(Subobjects(Mod_R))->Core(Mod_R); core of 025.quotient.
why: none
origin: derived 025.quotient-map-between
compute: as 025.quotient.
engines: none
formal: mathlib Submodule.Quotient.equiv
needs: 025.quotient-map-between 029.isomorphism
test: 2Z in Z gives Z/2. not: M/S and S determine the pair (Z/2 in Z/4 or in (Z/2)^2).
from: ; Mathlib, the declaration under formal

### 029.forget
kind: functor
statement: (S in M)|->(U(S) in U(M)) with the bijection U(E).
as-functor: Core(Subobjects(Mod_R))->Core(Subobjects(Sets)).
why: none
origin: derived 028.forget
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.core
needs: 028.forget 029.isomorphism
test: The complement U(M)-U(S) is carried to the complement. not: it is full.
from: api:029-A03 leaf:029-r03 ; Mathlib, the declaration under formal

### 029.transport
kind: method
statement: For E:M->N an isomorphism, E_*:Sub(M)->Sub(N), S|->E(S), an isomorphism of lattices with inverse E^{-1}_*; (FE)_*=F_*E_*.
as-functor: Core(Mod_R)->Core(complete lattices).
why: none
origin: derived 028.map
compute: images of generators.
engines: none
formal: mathlib Submodule.orderIsoMapComap
needs: 028.map 028.lattice
test: E(S∩T)=E(S)∩E(T) for isomorphisms E. not: for all linear maps.
from: api:029-A02 leaf:029-r02 ; Mathlib, the declaration under formal

### 029.stabilizer
kind: method
statement: Aut(S in M)={E in Aut(M): E(S)=S}, a subgroup of Aut(M), with homomorphisms to Aut(S) and Aut(M/S). The kernel of the map to Aut(S) x Aut(M/S) is Hom(M/S,S) by h|->1+i h q.
as-functor: Core(Subobjects(Mod_R))->Groups on automorphisms.
why: none
origin: derived 030.aut
compute: finite M: a set stabilizer; Z^n: arithmetic groups, given by generators only in favourable cases.
engines: GAP: Stabilizer for matrix groups acting on subspaces ; Magma: Stabilizer
formal: mathlib MulAction.stabilizer ; new for the maps to Aut(S) and Aut(M/S) and the kernel
needs: 030.aut 028.map 025.quotient-map-between 025.hom-group
test: For Z x 0 in Z^2 it is the upper triangular integer matrices with diagonal entries ±1. not: Aut(S in M)->Aut(S) is onto (S=2Z x Z in Z^2: exchanging (2,0) and (0,1) does not extend).
from: ; Mathlib, the declaration under formal

### 029.rank
kind: functor
statement: The triple (rank S, rank M, rank M/S) of cardinals of 030.rank.
as-functor: Core(Subobjects(Mod_R))->discrete cardinals, three functors; the first is 028.rank.
why: none
origin: derived 029.domain 029.ambient 029.quotient 030.rank
compute: as 030.rank.
engines: none
formal: mathlib Module.rank (of the three modules)
needs: 029.domain 029.ambient 029.quotient 030.rank
test: (1,2,1) for Z(1,2) in Z^2. not: over every R the first and third add up to the second.
from: api:029-A01 leaf:029-r01 api:029-A03 leaf:029-r03 ; Mathlib, the declaration under formal

### 029.quotient-invariants
kind: functor
statement: Every isomorphism invariant of modules (030) applied to M/S is an invariant of the pair: annihilator (S:M), length, Fitting ideals, invariant factors.
as-functor: Composite of 029.quotient with functors on Core(Mod_R).
why: none
origin: derived 029.quotient 030.annihilator 030.length
compute: as the invariant.
engines: none
formal: mathlib Submodule.Quotient.equiv
needs: 029.quotient 030.annihilator 030.length
test: For S=Z(2,0)+Z(0,3) in Z^2: Ann(M/S)=6Z, order 6. not: they determine the pair in general.
from: api:029-A02 leaf:029-r02 ; Mathlib, the declaration under formal

### 029.index
kind: functor
statement: [M:S]=card(M/S); [M:T]=[M:S][S:T] for T<=S<=M. If M is free of finite rank n over Z it is finite iff rank S=n, and then |det| of any map Z^n->Z^n with image S.
as-functor: Core(Subobjects(Mod_R))->discrete cardinals; it is 027.index of the inclusion.
why: The cardinal is defined for all pairs. Free of finite rank over Z is needed for the determinant formula (truth): 2 on Z^(N) is injective with infinite cokernel and no determinant.
origin: derived 027.index 028.inclusion
compute: M/S finitely generated over Z: product of invariant factors.
engines: Hecke: index ; Magma: Index
formal: mathlib Submodule.cardQuot (a natural number, 0 when the index is infinite), Submodule.natAbs_det_equiv
needs: 027.index 028.inclusion 029.quotient
test: [Z^2:2Z^2]=4. not: [M:S]=[M:T] implies S=T.
from: api:029-A04 leaf:029-r04 ; Mathlib, the declaration under formal

### 029.generalized-index
kind: method
statement: For S,T submodules of a finite-dimensional K-space V, K the fraction field of a Dedekind domain R, both finitely generated and spanning V, the index ideal [S:T] is the fractional ideal product of p^{a_p}, with a_p=length(S_p/(S_p∩T_p))-length(T_p/(S_p∩T_p)).
as-functor: Core of pairs of such submodules ->discrete group of fractional ideals; [S:T][T:U]=[S:U].
why: Finitely generated and spanning, Dedekind (truth): otherwise the lengths are infinite.
origin: native
compute: PID: determinant of a change of basis.
engines: none
formal: new from 025.length and 025.localization
needs: 025.length 025.localization 028.intersection
test: [Z:2Z]=(2) and [2Z:Z]=(2)^{-1}. not: [S:T]=(1) implies S=T.
from: ; standard theory

### 029.relative-position
kind: decision
statement: Decide whether some E in Aut(M) has E(S)=T. For M free of finite rank over a PID: iff M/S and M/T are isomorphic. For a field: iff dim S=dim T and codim S=codim T.
as-functor: Connected components of the fibre groupoid over M.
why: M free of finite rank over a PID (truth): in M=Z/2+Z/4 the subgroups generated by (1,0) and (0,2) are isomorphic with quotients Z/4 and (Z/2)^2, so they are not in one orbit. The PID case uses stacked bases.
origin: native
compute: Smith form (matrices-r.smith-form); finite M: orbit computation.
engines: AbstractAlgebra: snf (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/InvariantFactorDecomposition.jl)
formal: new from the stacked basis theorem, mathlib Submodule.smithNormalForm, Submodule.quotientEquivDirectSum (M/S as a sum of cyclic modules when rank S=rank M)
needs: 029.isomorphism 030.isomorphism-decision 029.quotient
test: Z(1,2) and Z(1,0) in Z^2 are in one orbit. not: Z(2,0) and Z(1,0) are.
from: api:029-A04 leaf:029-r04 ; standard theory

### 029.saturation-defect
kind: method
statement: sat(S)/S=tors(M/S), commutative R.
as-functor: Core(Subobjects(Mod_R))->Core(torsion-modules-r).
why: Commutativity as in 025.torsion.
origin: derived 028.saturation 025.torsion
compute: as 028.saturation.
engines: none
formal: mathlib Submodule.torsion (tors of a module over a commutative semiring) ; lean-categories LeanCategories.Lattices.Valued.saturation (sat(S), R a domain) ; new for sat(S) over a commutative ring and the isomorphism sat(S)/S≅tors(M/S)
needs: 028.saturation 025.torsion 029.quotient
test: For Z(2,4) in Z^2 it is Z/2. not: it is an invariant of the module S alone.
from: api:029-A04 leaf:029-r04 ; Mathlib, the declaration under formal

### 029.commensurable
kind: decision
statement: S,T<=M are commensurable if S/(S∩T) and T/(S∩T) have finite length (over Z: are finite when finitely generated). An equivalence relation on Sub(M) preserved by Aut(M).
as-functor: Relation on the fibres, natural for isomorphisms.
why: Finite length replaces "finite index" when R is not Z (truth): lines over an infinite field have infinite cardinality and length 1.
origin: derived 028.intersection 025.length
compute: finitely generated over Z: rank S=rank T=rank S∩T.
engines: none
formal: mathlib Subgroup.Commensurable, Subgroup.Commensurable.trans (finite index, any group: the case over ℤ with finitely generated quotients) ; new for finite length over R
needs: 028.intersection 025.length
test: 2Z and 3Z in Q. not: Z(1,0) and Z(0,1) in Z^2.
from: ; Mathlib, the declaration under formal

### 029.flags
kind: functor
statement: Finite chains S_1<=...<=S_k<=M up to isomorphisms of M preserving them; k=1 is this category.
as-functor: Core of the functor category [chain, Subobjects]; forgetting a member is a functor.
why: k finite is a choice of index poset; any poset is allowed as index.
origin: derived 028.order
compute: as 029.isomorphism, member by member.
engines: none
formal: mathlib CategoryTheory.ComposableArrows (chains in any category, with their morphisms), LTSeries (strict chains, without morphisms) ; new for the groupoid of chains of submodules
needs: 028.order 029.isomorphism
test: Complete flags of K^n form one orbit of Aut(K^n). not: pairs of flags form one orbit.
from: ; Mathlib, the declaration under formal

