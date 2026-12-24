# group-extensions: Extensions of groups
objects: short exact sequences 1→N→^iE→^pQ→1
morphisms: triples (n,e,q) commuting with i and p; equivalences are those with n=id_N,q=id_Q
kind: chosen
paired-with: none
equality: equality of classes under equivalence for fixed N,Q; isomorphism of E alone is coarser
forgets-to: group-extensions.ends 039.arrow
parallel-routes: to Grp by N, E and Q: two functors group-extensions.ends group-extensions.middle

### group-extensions.extension
kind: constructor
statement: i injective, p surjective, im i=ker p.
as-functor: full subcategory of Fun([2],Grp).
why: none
origin: native
compute: from a normal subgroup; from cocycles
engines: GAP: NaturalHomomorphismByNormalSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd)
formal: mathlib GroupExtension
needs: 013.kernel 013.quotient 039.arrow
test: ℤ/2→ℤ/4→ℤ/2. not: A₃→S₃→ℤ/3.
from: ; Mathlib/GroupTheory/GroupExtension/Defs.lean

### group-extensions.ends
kind: functor
statement: E↦(N,Q) and the outer action Q→Out(N), action Q→Aut(N) if N is abelian.
as-functor: Ext→Grp×Grp.
why: none
origin: native
compute: conjugation by lifts
engines: none
formal: mathlib GroupExtension.conjAct (the action E→Aut(N) only) ; lean-categories LeanCategories/Algebra/GroupTheory.lean (the group Out(N) and its quotient map), LeanCategories/Homological/GroupFactorSet.lean (the condition that a given action of Q on N is the induced one) ; new for the induced map Q→Out(N) and for Q→Aut(N) with N abelian
needs: group-extensions.extension 024.inner-automorphisms
test: central extension iff N abelian with trivial action. not: Q acts on N for nonabelian N.
from: ; outer action

### group-extensions.middle
kind: functor
statement: (N→E→Q)↦E.
as-functor: Ext→Grp; faithful: the maps on N and Q are determined by the map on E.
why: none
origin: native
compute: all
engines: none
formal: new (the middle group is a parameter of GroupExtension; GroupExtension.Equiv gives its isomorphisms, the functor on all morphisms is not there)
needs: group-extensions.extension
test: |E|=|N||Q|. not: E determines the extension class.
from: ; projection

### group-extensions.splitting
kind: decision
statement: Sections s: Q→E with ps=1 that are homomorphisms ↔ complements of N ↔ E≅N⋊Q over Q; for abelian N with a section, N-conjugacy classes of sections form an H^1(Q,N)-torsor.
as-functor: natural in pullback along Q'→Q.
why: finite or polycyclic for decision (computability).
origin: native
compute: linear equations for abelian N
engines: GAP: ComplementClassesRepresentatives (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppccom.gd) ; GAP polycyclic: ComplementClasses (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/cohom/cohom.gd)
formal: mathlib GroupExtension.Splitting
needs: group-extensions.extension 040.complement operator-groups.semidirect
test: S₃=A₃⋊ℤ/2. not: ℤ/4→ℤ/2 splits.
from: ; Mathlib GroupExtension.Splitting

### group-extensions.schur-zassenhaus
kind: theorem
statement: For finite G and N⊲G with gcd(|N|,|G/N|)=1 complements exist and are conjugate.
as-functor: vanishing of H^1 and H^2 plus induction; conjugacy uses solvability of N or Q.
why: coprime orders: ℤ/4 (truth).
origin: native
compute: finite
engines: none
formal: mathlib Subgroup.exists_right_complement'_of_coprime (existence) ; new for the conjugacy of complements
needs: group-extensions.splitting finite-groups.sylow
test: S₃. not: conjugacy fails for some coprime case.
from: ; Mathlib/GroupTheory/SchurZassenhaus.lean

### group-extensions.second-cohomology
kind: universal
statement: For a Q-module N: classes of extensions with this action ↔ H^2(Q,N)=Z^2/B^2, f: Q×Q→N with xf(y,z)−f(xy,z)+f(x,yz)−f(x,y)=0; f=0 is the semidirect product.
as-functor: covariant in N, contravariant in Q; pushout along N→N', pullback along Q'→Q.
why: N abelian (truth: for nonabelian N see group-extensions.nonabelian); finite Q or finite resolution, finitely generated N for computation (computability).
origin: native
compute: linear algebra on a presentation or resolution of Q
engines: GAP: TwoCohomology, TwoCocycles (https://github.com/gap-system/gap/blob/v4.14.0/lib/twocohom.gd) ; GAP: Extensions, ExtensionRepresentatives (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppcext.gd) ; GAP hap: Cohomology, ResolutionFiniteGroup (https://github.com/gap-packages/hap/blob/cdbd12785b7d/lib/hap.gd)
formal: mathlib groupCohomology.H2 (the group) ; lean-categories LeanCategories/Homological/GroupFactorSet.lean (the class of an extension), LeanCategories/Homological/GroupSectionDifference.lean (independence of the section), LeanCategories/Homological/FactorSetExtensionData.lean (the extension of a normalized cocycle) ; new for the bijection between classes
needs: group-extensions.extension 025.kernel
test: H^2(ℤ/2,ℤ/2)=ℤ/2: V₄ and ℤ/4. not: elements of H^2 biject with isomorphism classes of E.
from: ; cohomology with coefficients is owned by 084-group-modules

### group-extensions.baer-sum
kind: map
statement: E+E'=pushout along +: N×N→N of the pullback of E×E' along the diagonal of Q; gives the group structure of H^2.
as-functor: Ext(Q,N)×Ext(Q,N)→Ext(Q,N), natural in Q and N.
why: N abelian with one action (truth).
origin: native
compute: sum of cocycles
engines: none
formal: new
needs: group-extensions.second-cohomology 013.limit 013.quotient
test: ℤ/4+ℤ/4=V₄ in H^2(ℤ/2,ℤ/2). not: the middle group of E+E' is E×E'.
from: ; Mac Lane, Homology

### group-extensions.nonabelian
kind: universal
statement: Extensions with outer action θ: Q→Out(N) exist iff an obstruction in H^3(Q,Z(N)) vanishes; then they form a torsor under H^2(Q,Z(N)).
as-functor: natural in Q.
why: none
origin: native
compute: finite Q,N
engines: none
formal: lean-categories LeanCategories/Algebra/GroupTheory.lean (the group Out(N)), LeanCategories/Homological/FourTermCrossedExtension.lean (the normalized three-cochain of a four-term crossed extension, not proved to be a cocycle) ; new for the obstruction of θ and the torsor under H²(Q,Z(N))
needs: group-extensions.second-cohomology 024.inner-automorphisms
test: Z(N)=1: exactly one extension for each θ. not: each θ is realized.
from: ; Eilenberg–Mac Lane 1947

### group-extensions.isomorphism-classes-by-compatible-pairs
kind: method
statement: Orbits of compatible pairs in Aut(Q)×Aut(N) on H^2(Q,N) ↔ isomorphism classes of extensions as objects; if every isomorphism E→E' between middle groups maps N to N' (for example N=O_p(E) for all E), they are also the isomorphism classes of the groups E.
as-functor: quotient of group-extensions.second-cohomology by Core of the ends.
why: finite (computability).
origin: native
compute: finite N, Q
engines: GAP: CompatiblePairs, ExtensionRepresentatives (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppcext.gd)
formal: new
needs: group-extensions.second-cohomology 074.orbits 024.automorphism-group
test: central extensions of ℤ/3 by ℤ/3: 3 classes in H^2 and 2 orbits, (ℤ/3)² and ℤ/9. not: inequivalent extensions have non-isomorphic middle groups.
from: ; group construction
