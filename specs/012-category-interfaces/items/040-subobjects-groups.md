# 040-subobjects-groups: Subgroups
objects: pairs (G,H) with G a group and H⊆U(G) containing 1 and closed under products and inverses; equivalently monomorphisms H↪G up to isomorphism over G
morphisms: (G,H)→(G',H') is a homomorphism f: G→G' with f(H)⊆H'
kind: both-none
paired-with: none; a subgroup with chosen generators is a homomorphism F_Grp(S)→G, see generated-groups
equality: subgroups of one G: equality of subsets, decided by mutual membership of generators; conjugacy 040.conjugate-subgroups and abstract isomorphism 013.isomorphism are different relations; morphisms: as in 013
forgets-to: 040.domain 040.ambient 040.inclusion
parallel-routes: to groups through domain and through ambient: two functors 040.domain 040.ambient

### 040.subgroup
kind: constructor
statement: A subset H of G with 1∈H, xy∈H and x^{-1}∈H for x,y∈H; equivalently H≠∅ and xy^{-1}∈H.
as-functor: object part; for fixed G the poset Sub(G).
why: none
origin: native
compute: finite G: closure test; in general H is given by generators or as a kernel, stabilizer, preimage
engines: GAP: Subgroup, IsSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: subgroup, PermutationGroup_subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: subgroup (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: sub (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/GrpExt.jl)
formal: mathlib Subgroup.mem_carrier
needs: 013.group 012.submonoid
test: A_n={σ: sign σ=1} is one in S_n. not: the elements of order ≤2 form one in S₃.
from: api:040-A01 leaf:040-r01 m:groups:ambient_group m:groups:subgroup cat:permutation_groups:PermutationGroups m:groups:AlternatingGroup m:groups:is_subgroup_of

### 040.domain
kind: functor
statement: (G,H)↦H, f↦f|_H.
as-functor: Sub(Grp)→Grp; preserves limits.
why: none
origin: native
compute: all; generators kept
engines: none
formal: mathlib Subgroup.subtype
needs: 040.subgroup 013.group
test: the domain of (S₃,A₃) is ℤ/3. not: domain determines the pair.
from: api:040-A03 leaf:040-r03

### 040.ambient
kind: functor
statement: (G,H)↦G; a bifibration: cartesian lifts are preimages, cocartesian lifts images.
as-functor: Sub(Grp)→Grp with fibres Sub(G).
why: none
origin: native
compute: all
engines: none
formal: mathlib Subgroup.gc_map_comap
needs: 040.subgroup 040.image-preimage
test: f(H)⊆K iff H⊆f^{-1}(K). not: f(H∩K)=f(H)∩f(K) always.
from: api:040-A03 leaf:040-r03

### 040.inclusion
kind: functor
statement: (G,H)↦(H↪G), full and faithful onto monomorphisms up to isomorphism.
as-functor: Sub(Grp)→Arr(Grp), right adjoint of f↦(codomain, image).
why: none
origin: native
compute: all
engines: none
formal: mathlib Subgroup.subtype_injective
needs: 040.domain 040.ambient 039.arrow
test: f is mono iff it is isomorphic in Arr(Grp) to an inclusion. not: each arrow is.
from: api:040-A03 leaf:040-r03

### 040.membership
kind: decision
statement: Is x∈H, and if so the point of H over x and a word in the generators of H equal to x.
as-functor: lift of a point 1→U(G) through U(H)→U(G); unique if it exists.
why: finite, polycyclic, free, finitely generated abelian or congruence cases for a decision: undecidable for finitely generated subgroups of F₂×F₂ (Mihailova) (computability).
origin: native
compute: stabilizer chain sift; exponent echelon form in pc groups; Stallings graph; Smith form
engines: GAP: IN (https://github.com/gap-system/gap/blob/v4.14.0/lib/list.gi) ; GAP: EpimorphismFromFreeGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghomfp.gd) ; GAP: PreImagesRepresentative (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd) ; GAP: Factorization (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; SymPy: contains (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/free_groups.py) ; Sage: is_subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: word_problem (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py)
formal: mathlib Subgroup.mem_closure
needs: 040.subgroup 040.generated
test: (1234)∉A₄. not: a∈⟨a²,b⟩ in F({a,b}).
from: api:040-A05 leaf:040-r05 m:groups:word_problem cap:groups.order-and-membership

### 040.generated
kind: universal
statement: ⟨S⟩, least subgroup containing S: image of F_Grp(S)→G, products of elements of S⊔S^{-1}.
as-functor: closure P(U(G))→Sub(G), left adjoint of H↦U(H); f⟨S⟩=⟨f(S)⟩.
why: none
origin: derived 040.subgroup 013.free-adjunction
compute: every S; H is given by the generators
engines: GAP: Subgroup, ClosureGroup, GroupByGenerators (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: sub (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/GrpExt.jl)
formal: mathlib Subgroup.closure
needs: 040.subgroup 013.free-adjunction
test: ⟨(12),(123)⟩=S₃. not: ⟨S⟩ is the product set of S.
from: api:013-A16 leaf:013-r16 api:040-A06 leaf:040-r06

### 040.image-preimage
kind: universal
statement: For f: G→G' the monotone maps f_*: Sub(G)→Sub(G'), f^*: Sub(G')→Sub(G), f_*⊣f^*; f^*f_*H=H·ker f, f_*f^*K=K∩im f; subgroups of G/N ↔ subgroups of G containing N.
as-functor: Grp→adjoint pairs of posets.
why: finite or polycyclic data for preimage generators (computability).
origin: native
compute: images of generators; preimages by lifting generators and adding ker f
engines: GAP: Image, PreImage, PreImages (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd) ; Sage: image (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_morphism.py) ; Sage: preimage (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/libgap_morphism.py)
formal: mathlib Subgroup.map ; Subgroup.comap
needs: 040.subgroup 013.image 013.kernel
test: preimage of 1 is the kernel. not: f_* preserves intersections.
from: api:040-A08 leaf:040-r08 m:groups:natural_homomorphism

### 040.lattice
kind: method
statement: Sub(G) is a complete lattice: meets are intersections, joins ⟨H∪K⟩; HK is a subgroup iff HK=KH; |HK||H∩K|=|H||K|.
as-functor: G↦Sub(G), functor to complete lattices and join-preserving maps by 040.image-preimage.
why: finite groups for the counting formula with cancellation (truth in cardinals); finitely generated intersections fail in F₂×ℤ (computability).
origin: native
compute: finite: intersection by backtrack; free groups: fibre product of Stallings graphs; polycyclic: Zassenhaus
engines: GAP: Intersection (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; GAP: ClosureSubgroup, AsSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: intersection (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: intersect (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: mathlib Subgroup.mem_iInf, Subgroup.sup_eq_closure, Subgroup.mem_sup_of_normal_left ; new for the product formula |HK||H∩K|=|H||K|
needs: 040.generated
test: A₄∩D₈=V₄ in S₄. not: Sub(G) is distributive for each G (V₄).
from: api:040-A06 leaf:040-r06 m:groups:intersection

### 040.comparison
kind: decision
statement: H⊆K iff each generator of H lies in K; equality iff both inclusions.
as-functor: order relation of Sub(G).
why: finitely many generators and 040.membership in K (computability).
origin: native
compute: under these conditions
engines: GAP: IsSubset (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; GAP: IsSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: is_subgroup_of (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_aut.py) ; SymPy: is_subgroup (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib Subgroup.closure_le
needs: 040.membership
test: ⟨(12)(34)⟩⊆A₄. not: |H| divides |K| implies H⊆K.
from: api:040-A05 leaf:040-r05 api:040-A06 leaf:040-r06 m:groups:is_subgroup m:groups:equals

### 040.predicates
kind: method
statement: Commutative, cyclic, finite, order of H are those of 040.domain.
as-functor: precomposition with 040.domain.
why: none
origin: derived 040.domain 013.is-abelian
compute: as in 013
engines: GAP: IsAbelian (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; GAP: Size (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd)
formal: mathlib isMulCommutative_iff
needs: 040.domain 013.is-abelian 013.order
test: A₃ is abelian with 3 elements. not: H is abelian implies G is.
from: api:040-A04 leaf:040-r04

### 040.cosets
kind: functor
statement: G/H={xH}, H\G={Hx}; quotient maps from U(G); xH=yH iff x^{-1}y∈H; G acts on G/H on the left; inversion gives G/H≅H\G.
as-functor: Sub(Grp)→Set; for fixed G the functor from the orbit category; a homomorphism with f(H)⊆H' induces G/H→G'/H'.
why: finite index for listing (computability); decidable membership for equality (computability).
origin: native
compute: coset enumeration; canonical coset representative by stabilizer chain
engines: GAP: RightCosets, RightCoset (https://github.com/gap-system/gap/blob/v4.14.0/lib/csetgrp.gd) ; GAP: CosetTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: cosets (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: coset_table (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; SymPy: coset_factor (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: left_cosets, right_cosets (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/cosets.jl)
formal: mathlib QuotientGroup.leftRel
needs: 040.subgroup 001.quotient
test: |S₃/⟨(12)⟩|=3. not: xH=Hx always.
from: api:040-A06 leaf:040-r06 api:040-A11 leaf:040-r11 m:groups:cosets cap:groups.cosets

### 040.index
kind: method
statement: [G:H]=|G/H|, a cardinal; [G:K]=[G:H][H:K]; [G:H∩K]≤[G:H][G:K]; Lagrange |G|=[G:H]|H|.
as-functor: composite of 040.cosets on isomorphisms with cardinality.
why: finite index for termination of Todd–Coxeter; whether the index is finite is undecidable (computability).
origin: derived 040.cosets 005.cardinality
compute: orders; coset enumeration; Hermite form for ℤ^n; Stallings graph
engines: GAP: Index, IndexNC (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; SymPy: index (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: index (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GrpAb.jl)
formal: mathlib Subgroup.index
needs: 040.cosets 005.cardinality
test: [ℤ:3ℤ]=3. not: [G:H]=2 fails to imply normality.
from: api:040-A08 leaf:040-r08

### 040.transversal
kind: constructor
statement: A section s: G/H→U(G) of the projection; choices form ∏_{c∈G/H} c. Schreier transversals are prefix closed in given generators.
as-functor: chosen data on (G,H); no natural choice under Aut(G,H).
why: G/H listed and decidable membership for computing a section (computability).
origin: native
compute: finite index; ℤ^n with H of full rank by Hermite reduction
engines: GAP: RightTransversal (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: PositionCanonical (https://github.com/gap-system/gap/blob/v4.14.0/lib/list.gd) ; GAP: CanonicalRightCosetElement (https://github.com/gap-system/gap/blob/v4.14.0/lib/csetgrp.gd) ; Sage: transversals (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: right_transversal, left_transversal (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/cosets.jl) ; SymPy: coset_transversal (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib Subgroup.LeftTransversal
needs: 040.cosets
test: {1,(13),(23)} for ⟨(12)⟩ in S₃. not: a transversal is a subgroup in general.
from: api:040-A07 leaf:040-r07 m:groups:transversals

### 040.double-cosets
kind: functor
statement: H\G/K = orbits of H×K on U(G) by (h,k)g=hgk^{-1}; HgK ↔ K-orbits on H\G; stabilizer of g is {(h,g^{-1}hg)}≅H∩gKg^{-1}; |HgK|=|H||K|/|H∩gKg^{-1}|.
as-functor: functor on triples (G;H,K); H\G/K≅ isomorphism classes of the groupoid pullback BH×_{BG}BK.
why: finite index of one of them or finite G for listing (computability).
origin: derived 040.cosets 074.orbits
compute: orbits of K on cosets; ladders for S_n
engines: GAP: DoubleCosets, DoubleCosetRepsAndSizes, DoubleCoset (https://github.com/gap-system/gap/blob/v4.14.0/lib/csetgrp.gd) ; Oscar: double_cosets (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/cosets.jl)
formal: mathlib DoubleCoset.Quotient
needs: 040.cosets 074.orbits 074.orbit-stabilizer
test: S₂\S₃/S₂ has 2 elements. not: double cosets have equal size.
from: api:040-A07 leaf:040-r07 api:040-A11 leaf:040-r11

### 040.normal-subgroup
kind: constructor
statement: N with gNg^{-1}=N for all g; equivalently a kernel, a union of classes, or xN=Nx. Normal subgroups form a complete modular sublattice of Sub(G).
as-functor: full subcategory of Sub(Grp); N↦(G→G/N) equivalence with surjections.
why: none
origin: native
compute: test on generators of G and N
engines: GAP: IsNormal (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_normal (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: is_normal (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: is_normalized_by (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/schur_index.jl) ; Oscar: is_normal_subgroup (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: mathlib Subgroup.Normal
needs: 040.subgroup 013.conjugation 013.kernel
test: V₄ is normal in S₄. not: normality is transitive (⟨(12)(34)⟩⊲V₄⊲S₄).
from: m:groups:is_normal m:groups:normalizes

### 040.normal-closure
kind: universal
statement: ⟨⟨S⟩⟩=⟨gsg^{-1}⟩ least normal subgroup containing S; core(H)=⋂gHg^{-1} the greatest normal subgroup inside H=kernel of G on G/H.
as-functor: left and right adjoint of the inclusion Nor(G)→Sub(G).
why: finite G or finite index for generators (computability).
origin: native
compute: finite: closure under conjugation; core: kernel of the coset action
engines: GAP: NormalClosure, Core (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; SymPy: normal_closure (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: normal_closure, core (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Subgroup.normalClosure ; Subgroup.normalCore
needs: 040.normal-subgroup 040.generated
test: ⟨⟨(12)⟩⟩=S₃. not: core(⟨(12)⟩)=⟨(12)⟩ in S₃.
from: ; Mathlib/Algebra/Group/Subgroup/Basic.lean

### 040.normalizer
kind: method
statement: N_G(H)={g: gHg^{-1}=H}, stabilizer of H in Sub(G); the largest subgroup in which H is normal; N_G(H)/C_G(H)↪Aut(H).
as-functor: Core(Sub(Grp))→Sub(Grp).
why: finite or polycyclic G; infinite cases need a structure (computability).
origin: derived 040.conjugate-subgroups 074.stabilizer
compute: finite: partition backtrack
engines: GAP: Normalizer (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: normalizer (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: normalizer (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Subgroup.normalizer
needs: 040.conjugate-subgroups 074.stabilizer
test: N_{S₄}(⟨(1234)⟩) is D₈. not: N_G(N_G(H))=N_G(H) for each H.
from: m:groups:normalizer cap:groups.libgap-carriers-and-elements

### 040.centralizer
kind: method
statement: C_G(S)={g: gs=sg for all s∈S}; Galois connection S⊆C(T)⇔T⊆C(S); C=C³.
as-functor: 010.centralizer restricted; Core functor.
why: finite, polycyclic, free, matrix over finite field cases (computability).
origin: derived 040.ambient 010.centralizer
compute: backtrack; linear algebra for matrix algebras; roots in free groups
engines: GAP: Centralizer (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd) ; Sage: centralizer (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: centralizer (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: centralizer (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/matrices/linear_centralizer.jl)
formal: mathlib Subgroup.centralizer
needs: 010.centralizer 074.stabilizer
test: C_{S₃}((123))=A₃. not: C_G(H) contains H for all H.
from: m:groups:centralizer

### 040.center
kind: functor
statement: Z(G)=C_G(G)=ker(G→Aut G), characteristic and abelian.
as-functor: Core(Grp)→Sub(Grp); also for surjections f(Z(G))⊆Z(H).
why: invertible or surjective maps: ℤ/2→S₃ does not preserve centres (truth).
origin: derived 040.ambient 010.center
compute: finite; polycyclic; finitely presented nilpotent
engines: GAP: Centre (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd) ; Sage: center (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: center (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: center (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/group_characters.jl)
formal: mathlib Subgroup.center
needs: 040.centralizer 013.conjugation
test: Z(D₈) has order 2. not: Z(G/Z(G))=1 always.
from: api:024-A03 leaf:024-r03 api:040-A01 leaf:040-r01 m:groups:center m:groups:centralizer

### 040.conjugate-subgroups
kind: functor
statement: G acts on Sub(G) by gHg^{-1}; H~K iff in one orbit; the number of conjugates is [G:N_G(H)]; transporter set.
as-functor: Sub(G) as a G-set, G-equivariant for homomorphisms.
why: finite G for listing (computability).
origin: native
compute: finite: backtrack; Stallings graphs without base point for free groups
engines: GAP: ConjugateSubgroup, ConjugateSubgroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: ConjugacyClassSubgroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/grplatt.gd) ; GAP: RepresentativeAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; Sage: are_conjugate (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: is_conjugate_subgroup (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Subgroup.pointwiseMulAction, MulAut.conj ; new for the number of conjugates and the transporter
needs: 040.subgroup 013.conjugation 074.g-set
test: ⟨(12)⟩~⟨(13)⟩ in S₃. not: isomorphic subgroups are conjugate (⟨(12)⟩,⟨(12)(34)⟩ in S₄).
from: m:groups:are_conjugate m:groups:has_regular_subgroup ; regular subgroups up to conjugacy

### 040.subgroup-classes
kind: method
statement: All subgroups, all conjugacy classes of subgroups, normal and characteristic subgroups, their number.
as-functor: Core functor to finite posets with G-action.
why: finite G: ℤ has infinitely many subgroups (truth for finiteness of the list).
origin: native
compute: cyclic extension; lifting through the solvable radical; abelian groups by formula
engines: GAP: ConjugacyClassesSubgroups, LatticeSubgroups, NormalSubgroups, CharacteristicSubgroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: AllSubgroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/teaching.g) ; Sage: conjugacy_classes_subgroups, subgroups, normal_subgroups (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: all_subgroups (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_gap.py) ; Oscar: subgroup_classes (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl) ; Oscar: normal_subgroups (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: mathlib Subgroup.Normal, Subgroup.Characteristic (the predicates), MulAction.orbitRel (for the conjugation action of ConjAct G on subgroups) ; new for the listing and the counts
needs: 040.conjugate-subgroups 040.normal-subgroup
test: S₄ has 30 subgroups in 11 classes. not: A₄ has a subgroup of order 6.
from: m:groups:all_subgroups m:groups:subgroups m:groups:conjugacy_classes_subgroups m:groups:normal_subgroups m:groups:number_of_subgroups

### 040.maximal-and-minimal
kind: method
statement: Maximal subgroups; maximal normal subgroups N (G/N simple); minimal normal subgroups; the socle Soc(G) generated by the latter is a direct product of simple groups for finite G.
as-functor: Core functors to subsets of Sub(G).
why: finite: Prüfer groups have no maximal subgroup (truth); ℤ has no minimal normal subgroup (truth).
origin: native
compute: finite: maximal subgroups by O'Nan–Scott lifting
engines: GAP: MaximalSubgroupClassReps, MaximalNormalSubgroups, MinimalNormalSubgroups, Socle (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: maximal_normal_subgroups, minimal_normal_subgroups, socle (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: maximal_subgroups, socle (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib IsCoatom (maximal subgroups), IsSimpleGroup ; new for minimal normal subgroups and the socle
needs: 040.lattice 040.normal-subgroup
test: Soc(S₄)=V₄. not: Soc(G)≠1 for each G≠1.
from: m:groups:maximal_normal_subgroups m:groups:minimal_normal_subgroups m:groups:socle

### 040.quotient-functor
kind: universal
statement: Nor(Grp)→Grp, (G,N)↦G/N; H/(H∩N)≅HN/N; (G/N)/(K/N)≅G/K; subgroups between.
as-functor: left adjoint of G↦(G,1); the three isomorphism theorems are canonical isomorphisms.
why: none
origin: native
compute: as 013.quotient
engines: GAP: FactorGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: NaturalHomomorphismByNormalSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd)
formal: mathlib QuotientGroup.quotientInfEquivProdNormalQuotient ; QuotientGroup.quotientQuotientEquivQuotient
needs: 040.normal-subgroup 013.quotient
test: S₄/A₄≅ℤ/2. not: HN/N≅H for all H.
from: api:013-A17 leaf:013-r17

### 040.derived-subgroup
kind: functor
statement: [H,K]=⟨[h,k]⟩; G'=[G,G], the kernel of G→G^ab; f(G')⊆H'.
as-functor: subfunctor of id_Grp; [ , ] on pairs of subgroups, normal if both are.
why: finite index or polycyclic for generators: [F₂,F₂] is not finitely generated (computability).
origin: native
compute: finite: normal closure of commutators of generators
engines: GAP: DerivedSubgroup, CommutatorSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: commutator (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented_named.py) ; SymPy: derived_subgroup (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; SymPy: commutator (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/free_groups.py) ; Oscar: derived_subgroup (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: mathlib commutator
needs: 040.normal-closure 013.commutator
test: S_n'=A_n. not: each element of G' is a commutator in every group.
from: api:013-A14 leaf:013-r14 m:groups:commutator

### 040.derived-series
kind: functor
statement: G^{(0)}=G, G^{(i+1)}=[G^{(i)},G^{(i)}]; transfinitely, intersection at limits.
as-functor: Grp→filtered groups, functorial for all homomorphisms.
why: finite or polycyclic for termination and generators (computability).
origin: native
compute: finite; polycyclic; presentations with finite solvable quotients stepwise
engines: GAP: DerivedSeriesOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: derived_series (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: derived_series (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: derived_series (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: mathlib Subgroup.derivedSeries
needs: 040.derived-subgroup
test: S₄⊃A₄⊃V₄⊃1. not: the series of A₅ reaches 1.
from: m:groups:derived_series

### 040.lower-central-series
kind: functor
statement: γ_1=G, γ_{i+1}=[γ_i,G]; G/γ_{c+1} is the largest quotient of class ≤c; ⊕γ_i/γ_{i+1} is a graded Lie ring over ℤ.
as-functor: Grp→filtered groups.
why: finite, polycyclic, or quotients of presentations of given class (computability).
origin: native
compute: these; free groups by Hall bases
engines: GAP: LowerCentralSeriesOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: lower_central_series (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: lower_central_series (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: lower_central_series (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl) ; GAP nq: NilpotentQuotient (https://github.com/gap-packages/nq/blob/c98b426de452/gap/nq.gd)
formal: mathlib Subgroup.lowerCentralSeries ; new for the graded Lie ring
needs: 040.derived-subgroup
test: γ_2(S₃)=γ_3(S₃)=A₃. not: it reaches 1 for solvable groups.
from: m:groups:lower_central_series

### 040.upper-central-series
kind: functor
statement: Z_0=1, Z_{i+1}/Z_i=Z(G/Z_i); hypercentre is the union at the end.
as-functor: Core(Grp)→filtered groups; preserved by surjections.
why: as 040.center.
origin: native
compute: finite; polycyclic
engines: GAP: UpperCentralSeriesOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: upper_central_series (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib Subgroup.upperCentralSeries
needs: 040.center 013.quotient
test: Q₈: 1⊂Z(Q₈)⊂Q₈. not: Z_i=γ_{c+1-i} in general.
from: m:groups:upper_central_series

### 040.p-central-and-jennings-series
kind: functor
statement: For a prime p: lower exponent-p series P_{i+1}=[P_i,G]P_i^p; Jennings series D_n=∏_{ip^j≥n}γ_i^{p^j}={g: g-1∈I^n} in 𝔽_p[G].
as-functor: Grp→filtered groups.
why: finite p-group for termination at 1 (truth: S₃, p=2 stops above 1).
origin: native
compute: finite; p-quotients of presentations
engines: GAP: PCentralSeries, JenningsSeries (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP anupq: PqEpimorphism (https://github.com/gap-packages/anupq/blob/cb0223247a04/lib/anupq.gd) ; Oscar: p_central_series, jennings_series (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: new
needs: 040.lower-central-series
test: ℤ/4: P_2=2ℤ/4,P_3=0. not: D_n=γ_n for p-groups.
from: ; Jennings

### 040.frattini
kind: method
statement: Φ(G)=intersection of the maximal subgroups, G if none; the set of nongenerators; finite G: nilpotent; p-groups: Φ=G'G^p.
as-functor: Core functor; for surjections f(Φ(G))⊆Φ(H).
why: finite for nilpotency and computation (truth, computability).
origin: native
compute: finite
engines: GAP: FrattiniSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: frattini_subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: frattini_subgroup (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib frattini, frattini_nongenerating (one direction, for a coatomic subgroup lattice), frattini_nilpotent (finite G) ; new for equality with the set of nongenerators and Φ=G'G^p for p-groups
needs: 040.maximal-and-minimal
test: Φ(ℤ/4)=2ℤ/4. not: Φ(H)⊆Φ(G) for each H≤G.
from: m:groups:frattini_subgroup

### 040.fitting-and-radicals
kind: method
statement: Fit(G) generated by normal nilpotent subgroups; solvable radical, O_p(G) the largest normal p-subgroup, O_{p'}; for finite G each is itself of the type.
as-functor: Core functors to Sub.
why: finite or polycyclic: in general the join of infinitely many nilpotent normal subgroups need not be nilpotent (truth).
origin: native
compute: finite
engines: GAP: FittingSubgroup, SolvableRadical, PCore (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: fitting_subgroup, solvable_radical (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: fitting_subgroup, solvable_radical, pcore (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: new
needs: 040.normal-subgroup 013.is-nilpotent 013.is-solvable
test: Fit(S₄)=V₄. not: Fit(A₅)=A₅.
from: m:groups:fitting_subgroup m:groups:solvable_radical

### 040.characteristic-subgroups
kind: decision
statement: H with a(H)=H for all a∈Aut(G); fully invariant if f(H)⊆H for f∈End(G). Characteristic in normal is normal; characteristic is transitive.
as-functor: fixed points of Aut(G) on Sub(G).
why: generators of Aut(G) for the test (computability).
origin: native
compute: finite
engines: GAP: IsCharacteristicSubgroup, CharacteristicSubgroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Oscar: is_characteristic_subgroup, characteristic_subgroups (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: mathlib Subgroup.Characteristic
needs: 040.subgroup 024.automorphism-group
test: Z(G) is characteristic. not: each normal subgroup is (V₄).
from: ; Mathlib/Algebra/Group/Subgroup/Basic.lean

### 040.composition-series
kind: method
statement: Chain G=G_0⊳G_1⊳⋯⊳G_n=1 with simple factors; the multiset of factors is independent of the chain (Jordan–Hölder). Chief series: normal in G and minimal such.
as-functor: the multiset of factors is a functor on Core; a series is chosen data.
why: chain conditions for existence: ℤ has none (truth).
origin: native
compute: finite: constructive recognition; pc groups directly
engines: GAP: CompositionSeries, ChiefSeries, DisplayCompositionSeries (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: composition_series (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: composition_series (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: composition_series, chief_series (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: mathlib CompositionSeries.jordan_holder (for a JordanHolderLattice) ; new for groups (no such instance on subgroups) and for chief series
needs: 040.normal-subgroup 013.is-simple
test: S₄ has factors 2,3,2,2. not: the factors determine G (ℤ/4,V₄).
from: m:groups:composition_series

### 040.complement
kind: decision
statement: K is a complement of H if HK=G, H∩K=1; then U(H)×U(K)→U(G) is bijective. For normal N complements correspond to homomorphic sections of G→G/N; if one complement K exists, the N-conjugacy classes of complements are in bijection with operator-groups.nonabelian-h1 of K acting on N by conjugation, K being the base point.
as-functor: relation on Sub(G).
why: finite, or pc groups with N abelian by linear equations (computability).
origin: native
compute: these
engines: GAP: ComplementClassesRepresentatives (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppccom.gd) ; Oscar: complement_classes (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Subgroup.IsComplement, SemidirectProduct.mulEquivSubgroup, GroupExtension.Splitting, GroupExtension.IsConj (sections and their N-conjugacy) ; new for the bijection of the classes with nonabelian H¹
needs: 040.lattice 040.transversal
test: ⟨(12)⟩ complements A₃ in S₃. not: 2ℤ/4 has a complement.
from: ; Mathlib/GroupTheory/Complement.lean

### 040.commensurability
kind: decision
statement: H~K iff [H:H∩K] and [K:H∩K] are finite; the commensurator {g: gHg^{-1}~H} is a subgroup.
as-functor: equivalence relation on Sub(G) preserved by automorphisms.
why: no general decision; arithmetic groups and finitely generated subgroups of free groups (computability).
origin: native
compute: these cases by index computations
engines: none
formal: mathlib Subgroup.Commensurable, Subgroup.Commensurable.commensurator
needs: 040.index 040.lattice
test: 2ℤ~3ℤ in ℚ. not: ℤ~0.
from: ; Mathlib/GroupTheory/Commensurable.lean

### 040.goursat
kind: universal
statement: Subgroups of G×H ↔ quintuples (G_1,N_1,H_1,M_1,θ: G_1/N_1≅H_1/M_1), N_1⊲G_1≤G, M_1⊲H_1≤H.
as-functor: bijection natural for isomorphisms; subdirect products are the case G_1=G,H_1=H.
why: finite for listing (computability).
origin: native
compute: finite
engines: GAP: SubdirectProducts, SubdirectProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd)
formal: mathlib Subgroup.goursat (existence of the quintuple) ; new for its uniqueness and the bijection
needs: 040.normal-subgroup 040.quotient-functor 013.limit
test: graph of θ: G≅H is the case N=M=1. not: subgroups of G×H are products.
from: ; Mathlib/GroupTheory/Goursat.lean

### 040.locus
kind: method
statement: For a property P of subgroups invariant under a group Γ acting on G, the set {H≤G: P(H)} with its Γ-action, orbits, and stabilizers; e.g. isotropic subgroups of a finite quadratic module under its isometry group.
as-functor: subfunctor of Sub: Core→Set.
why: finite G and decidable P for listing (computability).
origin: derived 040.ambient 074.orbits
compute: finite; isotropic case by orbit enumeration of points then extension
engines: GAP: OrbitsDomain (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; GAP: ConjugacyClassesSubgroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd)
formal: new
needs: 040.subgroup-classes 074.orbits
test: on (ℤ/2)² with q(x,y)=xy/2 mod 1 there are 2 isotropic subgroups of order 2. not: isotropic subgroups form a sublattice.
from: api:040-A10 leaf:040-r10 api:040-A09 leaf:040-r09

### 040.stabilizer-subgroup
kind: method
statement: For an action on X and x∈X the pair (G,G_x); conjugate for points in one orbit.
as-functor: 074.stabilizer as an object of Sub(Grp).
why: none
origin: derived 040.ambient 074.stabilizer
compute: as there
engines: none
formal: mathlib MulAction.stabilizer
needs: 074.stabilizer
test: stabilizer of 1 in S₃ is ⟨(23)⟩. not: stabilizers are normal.
from: api:040-A02 leaf:040-r02 api:040-A09 leaf:040-r09
