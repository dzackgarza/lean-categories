# 048-quotients-modules-r: Quotient modules and epimorphisms
objects: epimorphisms q:M->Q in Mod_R. Over a fixed M each is isomorphic, by a unique isomorphism under M, to M->M/ker q; so a quotient of M is the same as a submodule of M.
morphisms: squares (b:M->N, c:Q->Q') with c q=q' b. c is determined by b. Under id_M: at most one map, present iff ker q is contained in ker q'.
kind: both-none
paired-with: none; a choice of representatives M/N -> M is a function of sets, separate data (048.representative)
equality: in Q: q(m)=q(m') iff m-m' in ker q (048.point-equality). Quotients of M are equal iff their kernels are equal submodules. Isomorphic quotient modules M/S and M/T need not have S=T.
forgets-to: 048.ambient, 048.codomain (to Mod_R), 048.inclusion-in-arrows (to 027), 048.forget (to quotients of sets)
parallel-routes: Quotients(Mod_R) -> Mod_R by ambient or codomain: `two functors 048.ambient 048.codomain`. The set of cosets as quotient of U(M), and U(Q): `cell 048.forget-cell`. Quotients(Mod_R) -> Subobjects(Mod_R) by the kernel, then ambient, against 048.ambient: `cell 048.kernel-correspondence`.

### 048.quotient
kind: constructor
statement: From an epimorphism q:M->Q the object q.
as-functor: Objects of the full subcategory of Arr(Mod_R) on epimorphisms.
why: none
origin: native
compute: surjectivity: 025.is-surjective.
engines: CAP: IsEpimorphism (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib CategoryTheory.Epi
needs: 027.arrow 025.is-surjective
test: Z->Z/6. not: Z->Q is an object (it is not onto).
from: api:048-A01 leaf:048-r01 ; Mathlib, the declaration under formal

### 048.quotient-by-submodule
kind: constructor
statement: From S<=M the object q_S:M->M/S.
as-functor: Functor Subobjects(Mod_R)->Quotients(Mod_R), (S in M)|->q_S, an equivalence (048.kernel-correspondence).
why: none
origin: derived 025.quotient
compute: as 025.quotient.
engines: Oscar: quo (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Magma: quo (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; AbstractAlgebra: quo (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/QuotientModule.jl) ; SymPy: quotient_module (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py)
formal: mathlib Submodule.mkQ
needs: 025.quotient 048.quotient 028.submodule
test: S=6Z gives Z->Z/6. not: S must be fully invariant (any submodule is allowed).
from: m:modules:cover api:028-A05 leaf:028-r05 api:048-A03 leaf:048-r03 ; Mathlib, the declaration under formal

### 048.quotient-by-relations
kind: constructor
statement: From any family (x_i,y_i) of pairs in M, the quotient by the least linear equivalence relation containing them, M/span(x_i-y_i).
as-functor: Coequalizer of two maps R^(I)->M.
why: none
origin: derived 025.coequalizer 028.span
compute: I finite and M finitely generated: add relations, for all R.
engines: none
formal: mathlib Submodule.span
needs: 025.coequalizer 028.span 048.quotient
test: 1~7 in Z gives Z/6. not: only the listed pairs become equal.
from: m:modules:relations m:modules:free_relations ; Mathlib, the declaration under formal

### 048.ambient
kind: functor
statement: (q:M->Q)|->M; faithful.
as-functor: Quotients(Mod_R)->Mod_R.
why: none
origin: derived 027.domain
compute: total.
engines: none
formal: mathlib CategoryTheory.Arrow.leftFunc
needs: 027.domain 048.quotient
test: Z->Z/6 has ambient Z. not: the ambient is determined by Q.
from: ; Mathlib, the declaration under formal

### 048.codomain
kind: functor
statement: (q:M->Q)|->Q.
as-functor: Quotients(Mod_R)->Mod_R.
why: none
origin: derived 027.codomain
compute: total.
engines: none
formal: mathlib CategoryTheory.Arrow.rightFunc
needs: 027.codomain 048.quotient
test: Z->Z/6 has codomain Z/6. not: the codomain functor is faithful (Q=0).
from: api:048-A01 leaf:048-r01 ; Mathlib, the declaration under formal

### 048.inclusion-in-arrows
kind: functor
statement: q|->q as an object of 027; full and faithful; left adjoint of 027.coimage.
as-functor: Quotients(Mod_R)->Arr(Mod_R).
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.ObjectProperty.ι
needs: 048.quotient 027.square
test: A map of quotients is a commuting square. not: every arrow is a quotient.
from: api:048-A01 leaf:048-r01 ; Mathlib, the declaration under formal

### 048.forget
kind: functor
statement: q|->U(q), a surjection of sets, equivalently the equivalence relation m~m' iff q(m)=q(m') on U(M).
as-functor: Quotients(Mod_R)->quotients in Sets.
why: none
origin: derived 025.forget-to-sets
compute: total.
engines: none
formal: mathlib Submodule.quotientRel
needs: 025.forget-to-sets 048.quotient 001.quotient
test: The classes of Z->Z/2 are even and odd integers. not: every equivalence relation on U(M) arises.
from: ; Mathlib, the declaration under formal

### 048.forget-cell
kind: cell
statement: U(M/S)=U(M)/~_S by m+S|->[m].
as-functor: Invertible 2-cell from U after 048.codomain to the quotient set functor after 048.forget.
why: none
origin: derived 025.quotient 048.forget
compute: total.
engines: none
formal: mathlib Submodule.Quotient.mk
needs: 025.quotient 048.forget 048.codomain
test: The nth element of Z/6 can be taken as a class of integers. not: classes are single integers.
from: ; Mathlib, the declaration under formal

### 048.kernel-correspondence
kind: comparison
statement: q|->ker q and S|->q_S are inverse up to unique isomorphism: M/ker q=Q under M, and ker(q_S)=S.
as-functor: Equivalence Quotients(Mod_R)=Subobjects(Mod_R), identity on ambients.
why: none
origin: derived 025.kernel 025.coimage-image
compute: kernels and quotients over an ELA ring.
engines: none
formal: mathlib LinearMap.quotKerEquivOfSurjective
needs: 025.kernel 025.coimage-image 048.quotient-by-submodule
test: Quotients of Z correspond to n>=0. not: M/S=M/T as modules implies S=T (Z^2 by the two axes).
from: m:modules:relations api:048-A03 leaf:048-r03 ; Mathlib, the declaration under formal

### 048.order
kind: decision
statement: q factors q' (there is c with c q=q') iff ker q<=ker q'; then c is unique and onto.
as-functor: Morphisms in the fibre over M; the poset of quotients is isomorphic to Sub(M) by ker.
why: none
origin: derived 028.order 048.kernel-correspondence
compute: 028.order on kernels.
engines: CAP: IsCodominating (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib Submodule.factor
needs: 028.order 048.kernel-correspondence
test: Z/6 factors Z->Z/2. not: Z->Z/4 factors through Z->Z/6.
from: ; Mathlib, the declaration under formal

### 048.equality
kind: decision
statement: Two quotients of one M are equal iff their kernels are.
as-functor: Isomorphism in the fibre over M.
why: none
origin: derived 028.equality 048.kernel-correspondence
compute: as 028.equality.
engines: none
formal: mathlib Submodule.quotEquivOfEq
needs: 028.equality 048.kernel-correspondence
test: Z/<4,6>=Z/<2>. not: comparing the codomains up to isomorphism decides it.
from: ; Mathlib, the declaration under formal

### 048.point-equality
kind: decision
statement: q(m)=q(m') iff m-m' in ker q. This is the equality of 025.element-equality in Q, computed in M.
as-functor: Pullback of 028.membership along the difference map M x M->M.
why: none
origin: derived 028.membership 025.addition
compute: whenever membership in ker q is decidable.
engines: SymPy: QuotientModule elements compare through contains (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; Oscar: is_zero (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl)
formal: mathlib Submodule.Quotient.eq
needs: 028.membership 025.addition
test: In Z^2/Z(1,2): (3,6)=0. not: (1,1)=0 there.
from: api:048-A07 leaf:048-r08 leaf:048-r06 ; Mathlib, the declaration under formal

### 048.representative
kind: method
statement: A chosen m with q(m)=y, for y in Q. The set of all is a coset of ker q. A choice for all y is a section of sets.
as-functor: Fibre of U(q) over y: a torsor under ker q. A linear section exists iff q splits.
why: none
origin: derived 025.solution-fibre
compute: Q given as M/S: representatives are stored. Normal forms give a canonical one, relative to a chosen basis or monomial order.
engines: Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py) ; Oscar: preimage (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl)
formal: mathlib Submodule.Quotient.mk_surjective
needs: 025.solution-fibre 048.quotient
test: Representatives of 1 in Z/6: 1+6Z. not: representatives can always be chosen additively (Z->Z/6).
from: m:modules:lift m:modules:lift_map api:048-A04 leaf:048-r04 ; Mathlib, the declaration under formal

### 048.descend
kind: universal
statement: For q:M->Q epi and g:M->N with g(ker q)=0 the unique gbar:Q->N with gbar q=g. ker gbar=q(ker g), im gbar=im g.
as-functor: Hom(Q,N)={g in Hom(M,N): g(ker q)=0}, natural in N.
why: none
origin: derived 025.quotient
compute: g(ker q)=0 is checked on generators of ker q; without them a proof is an input.
engines: CAP: CokernelColift, ColiftAlongEpimorphism (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; SymPy: quotient_domain (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/homomorphisms.py)
formal: mathlib Submodule.liftQ
needs: 025.quotient 048.quotient
test: Z->Z/2 descends to Z/6->Z/2. not: Z->Z/4 descends to Z/6.
from: api:048-A02 leaf:048-r02 api:048-A06 leaf:048-r07 ; Mathlib, the declaration under formal

### 048.induced-map
kind: map
statement: For b:M->N with b(ker q)<=ker q' the unique c:Q->Q' with c q=q' b.
as-functor: Constructor of morphisms of this category from b.
why: none
origin: derived 048.descend 025.quotient-map-between
compute: as 048.descend.
engines: Macaulay2: inducedMap (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/inducedMap-doc.m2)
formal: mathlib Submodule.mapQ
needs: 048.descend 025.quotient-map-between
test: 3:Z->Z gives Z/2->Z/6. not: c injective whenever b is.
from: api:048-A04 leaf:048-r04 api:048-A07 leaf:048-r08 api:048-A09 leaf:048-r10 ; Mathlib, the declaration under formal

### 048.subset-of-quotient
kind: method
statement: For T<=Q, q^{-1}(T) is the submodule of M containing ker q corresponding to it; q(S)=(S+ker q)/ker q for S<=M. Membership y in T iff any representative lies in q^{-1}(T).
as-functor: Isomorphism Sub(Q)={S in Sub(M): ker q<=S}, order preserving in both directions.
why: none
origin: derived 028.map-comap-adjunction
compute: membership in q^{-1}(T).
engines: none
formal: mathlib Submodule.comapMkQRelIso, Submodule.comap_map_eq (q^{-1}(q(S))=S+ker q)
needs: 028.map-comap-adjunction 048.quotient
test: Subgroups of Z/12 are nZ/12 with n | 12. not: q(S)=q(T) implies S=T.
from: ; Mathlib, the declaration under formal

### 048.third-isomorphism
kind: comparison
statement: For S<=T<=M: (M/S)/(T/S)=M/T, (m+S)+T/S|->m+T; and 0->T/S->M/S->M/T->0 is exact.
as-functor: Natural for maps of triples.
why: none
origin: derived 048.descend 025.coimage-image
compute: explicit both ways.
engines: none
formal: mathlib Submodule.quotientQuotientEquivQuotient
needs: 048.descend 025.coimage-image
test: (Z/12)/(4Z/12)=Z/4. not: T/S is a summand of M/S.
from: api:048-A04 leaf:048-r04 ; Mathlib, the declaration under formal

### 048.meet-join
kind: universal
statement: For submodules S,T of M the pushout of M/S<-M->M/T is M/(S+T), and M/(S∩T)->M/S x_{M/(S+T)} M/T is an isomorphism. So 0->M/(S∩T)->M/S+M/T->M/(S+T)->0 is exact, with maps (x,x) and (x,y)|->x-y. For a family (S_i) the wide pushout is M/sum S_i, and M/(intersection of the S_i) embeds in the product of the M/S_i.
as-functor: Join and meet in the fibre of quotients over M, ordered by ker as in 048.order; quotient by S+T is the join of the two kernels.
why: none
origin: derived 028.sum 028.intersection 048.kernel-correspondence 048.order
compute: 028.sum and 028.intersection on the kernels.
engines: none
formal: new from Submodule.factor, Submodule.mem_sup and Submodule.mem_inf
needs: 028.sum 028.intersection 048.kernel-correspondence 048.order
test: For 4Z,6Z in Z: pushout Z/2, and Z/12 = Z/4 x_{Z/2} Z/6. not: Z/12->Z/4 x Z/6 is onto.
from: survey; Mathlib/LinearAlgebra/Quotient/Basic.lean

### 048.quotient-isomorphism
kind: comparison
statement: An isomorphism E:M->N with E(S)=T induces M/S->N/T. In particular M/S=M/T if S=T, and replacing generators of S by others gives the identity on M/S.
as-functor: Core of this category; equivalent to 029.
why: none
origin: derived 048.induced-map
compute: as 048.induced-map.
engines: none
formal: mathlib Submodule.Quotient.equiv
needs: 048.induced-map 029.isomorphism
test: Z^2/<(2,0),(0,3)>=Z/6 by a change of basis. not: every isomorphism M/S->M/T lifts to an automorphism of M (Z^1, S=T=5Z, multiplication by 2).
from: api:048-A07 leaf:048-r08 ; Mathlib, the declaration under formal

### 048.subquotient
kind: constructor
statement: For S<=T<=M the module T/S, with T->M and T->T/S; equivalently a submodule of M/S, equivalently a quotient of T. Homology of a complex is a subquotient.
as-functor: Category of spans M<-T->Q, mono and epi; composition by pullback makes subquotients of subquotients subquotients.
why: none
origin: derived 025.quotient 028.inclusion-map
compute: generators of T and relations S, over an ELA ring.
engines: Oscar: SubquoModule, subquotient (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: subquotient (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/subquotient-doc.m2)
formal: mathlib Submodule.submoduleOf
needs: 025.quotient 028.inclusion-map 048.quotient
test: 2Z/6Z is a subquotient of Z of order 3. not: every subquotient of M is a submodule of M (Z/2 of Z).
from: api:048-A05 leaf:048-r05 ; Mathlib, the declaration under formal

### 048.subquotient-map
kind: map
statement: b:M->N with b(T)<=T' and b(S)<=S' induces T/S->T'/S'. The Zassenhaus lemma: for S'<=S, T'<=T in M, (S'+S∩T)/(S'+S∩T')=(T'+S∩T)/(T'+S'∩T).
as-functor: Functor from modules with two-step filtration to Mod_R.
why: none
origin: derived 048.induced-map 028.inclusion-map
compute: on generators.
engines: none
formal: mathlib Submodule.mapQ, Submodule.submoduleOf (T/S as the quotient of T by the preimage of S) ; new for the Zassenhaus lemma
needs: 048.induced-map 028.inclusion-map 028.modular-isomorphism
test: 2:Z->Z maps 2Z/6Z to 4Z/12Z isomorphically. not: b injective implies the induced map injective.
from: api:048-A05 leaf:048-r05 ; Mathlib, the declaration under formal

### 048.section-of-torsion-free-quotient
kind: method
statement: Let R be an integral domain. If M/tors(M) is projective (for example M finitely generated over a PID or Dedekind domain) then M->M/tors M has a linear section, and M=tors(M)+F with F the image. Sections form a torsor under Hom(M/tors M,tors M).
as-functor: Not natural in M: no functorial choice of F.
why: Projectivity (truth): prod_p Z/p over Z does not split. Domain (truth): the torsion elements need not form a submodule otherwise, as in Z/6 over itself.
origin: derived 025.torsion-free-quotient 025.split-sequence
compute: lift a basis of the free quotient.
engines: none
formal: mathlib Module.projective_lifting_property, Submodule.torsion ; new for the decomposition and the torsor of sections
needs: 025.torsion-free-quotient 025.split-sequence 025.is-projective
test: In Z+Z/2 the images of 1|->(1,0) and 1|->(1,1) are two choices of F. not: F is unique.
from: api:028-A09 leaf:028-r09 api:048-A08 leaf:048-r09 ; Mathlib, the declaration under formal

### 048.dual-of-quotient
kind: comparison
statement: Hom(M/S,N)={f in Hom(M,N): f(S)=0}; in particular (M/S)^*=S^perp.
as-functor: Natural in N and in (M,S).
why: none
origin: derived 025.hom-left-exact 028.annihilator-duality
compute: total.
engines: none
formal: mathlib Submodule.dualQuotEquivDualAnnihilator
needs: 025.hom-left-exact 028.annihilator-duality
test: (Z^2/Z(1,1))^*=Z(1,-1). not: restriction M^*->S^* is always onto (S=2Z in Z).
from: ; Mathlib, the declaration under formal

### 048.quotients-of-product-type
kind: comparison
statement: (sum M_i)/(sum S_i)=sum (M_i/S_i) and (prod M_i)/(prod S_i)=prod (M_i/S_i) for any families S_i<=M_i. For pairwise coprime two-sided ideals I_1,..,I_n of R: M/(I_1∩..∩I_n)M=prod_i M/I_iM (047.coprime-and-crt tensored with M).
as-functor: Natural isomorphisms; coproducts and products are exact in Mod_R.
why: Pairwise coprime, finitely many (truth): Z->prod_p Z/p is not onto.
origin: derived 025.direct-sum 025.product 025.quotient
compute: total; the inverse uses e_i with e_i=1 mod I_i and 0 mod I_j.
engines: none
formal: mathlib Submodule.quotientPi (finite products) ; new for infinite sums and products
needs: 025.direct-sum 025.product 025.quotient 047.coprime-and-crt
test: Z/6=Z/2 x Z/3. not: M/(S∩T)=M/S x M/T for all S,T.
from: ; Mathlib, the declaration under formal

