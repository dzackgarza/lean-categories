# 028-subobjects-modules-r: Submodules and monomorphisms
objects: monomorphisms i:S->M in Mod_R. Over a fixed M each is isomorphic, by a unique isomorphism over M, to the inclusion of one submodule, its image; so a submodule of M is an isomorphism class over M. No finite generation is assumed.
morphisms: squares (a:S->T, b:M->N) with j a=b i. a is determined by b. Over id_M: at most one map, present iff im i is contained in im j.
kind: both-none
paired-with: none; chosen generators are a separate datum (051, 052)
equality: S=T for submodules of one M means equality of images in M (028.equality). This is not an isomorphism S=T of modules, and not equality of generators. Submodules of different ambients are compared only through a map of ambients (029).
forgets-to: 028.domain, 028.ambient (to Mod_R), 028.inclusion (to 027), 028.forget (to subobjects of sets)
parallel-routes: Subobjects(Mod_R) -> Mod_R through domain or ambient: `two functors 028.domain 028.ambient`. Subobjects -> Mod_R -> Sets by domain, and Subobjects(Mod_R) -> Subobjects(Sets) -> Sets by domain: `cell 028.forget-cell`. Subobjects -> 027 -> domain and 028.domain: identity, `cell 028.forget-cell`.

### 028.submodule
kind: constructor
statement: From a subset S of U(M) containing 0 and closed under + and all r in R, the inclusion S->M. From a mono i:S->M, the submodule im(i).
as-functor: Bijection between closed subsets of U(M) and isomorphism classes of monos over M; Sub(M).
why: none
origin: native
compute: closure can be proved, or guaranteed by the generated form 028.span.
engines: Oscar: sub (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Magma: sub (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; AbstractAlgebra: sub (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Submodule.jl) ; SymPy: submodule (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; GAP: SubAlgebraModule (https://github.com/gap-system/gap/blob/master/lib/algrep.gd)
formal: mathlib ModuleCat.subobjectModule
needs: 025.linear-map 025.is-injective
test: {(a,b): a+b even} in Z^2. not: {(a,b): ab=0} is a submodule of Z^2.
from: m:modules:Submodule_free_ambient api:025-A07 leaf:025-r07 api:028-A01 leaf:028-r01 ; Mathlib, the declaration under formal

### 028.domain
kind: functor
statement: (i:S->M)|->S, (a,b)|->a.
as-functor: Subobjects(Mod_R)->Mod_R.
why: none
origin: native
compute: total.
engines: none
formal: mathlib Submodule.subtype
needs: 028.submodule 025.linear-map
test: dom(2Z in Z)=2Z, isomorphic to Z. not: dom(S)=dom(T) as modules implies S=T.
from: api:025-A07 leaf:025-r07 api:028-A02 leaf:028-r02 ; Mathlib, the declaration under formal

### 028.ambient
kind: functor
statement: (i:S->M)|->M, (a,b)|->b. Its fibre over M is the poset Sub(M); it is a fibration by f^{-1} and an opfibration by direct image.
as-functor: Subobjects(Mod_R)->Mod_R, faithful.
why: none
origin: native
compute: total.
engines: none
formal: mathlib Submodule.map, Submodule.comap, Submodule.gc_map_comap (the fibres) ; new for the total category and its bifibration
needs: 028.submodule 025.linear-map
test: amb(2Z in Z)=Z. not: amb is full (id_Z is not a map from (Z in Z) to (2Z in Z)).
from: m:modules:ambient_module ; Mathlib, the declaration under formal

### 028.inclusion
kind: functor
statement: i|->i as an object of 027; full and faithful onto monomorphisms.
as-functor: Subobjects(Mod_R)->Arr(Mod_R), right adjoint of 027.image.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.MonoOver.forget
needs: 028.submodule 027.square
test: 2Z->Z is sent to that arrow. not: every arrow of Mod_R is in the image.
from: api:028-A02 leaf:028-r02 ; Mathlib, the declaration under formal

### 028.forget
kind: functor
statement: i|->U(i), a subset of U(M).
as-functor: Subobjects(Mod_R)->Subobjects(Sets), on fibres the inclusion Sub(M)->Powerset(U(M)), which preserves arbitrary intersections and directed unions and has left adjoint 028.span.
why: none
origin: native
compute: total.
engines: none
formal: mathlib SetLike.coe
needs: 028.submodule 025.forget-to-sets 001.powerset
test: It sends S∩T to the intersection of sets. not: it sends S+T to the union.
from: api:028-A02 leaf:028-r02 ; Mathlib, the declaration under formal

### 028.forget-cell
kind: cell
statement: The underlying set of dom(i) is the domain of the subset U(i), and dom after 028.inclusion is 027.domain after it; identity components.
as-functor: Two invertible 2-cells of functors Subobjects(Mod_R)->Sets and ->Mod_R.
why: none
origin: native
compute: total.
engines: none
formal: mathlib Submodule.coe_subtype
needs: 028.domain 028.inclusion 028.forget 027.domain
test: An element of 2Z is an even integer by either route. not: domain and ambient give the same set.
from: ; Mathlib, the declaration under formal

### 028.membership
kind: decision
statement: Given x in U(M) decide x in S, equivalently x=i(y) for some, then unique, y.
as-functor: Characteristic function U(M)->{true,false} of the subset 028.forget(S).
why: Computability: for the free module over R=Z[G], G with unsolvable generalized word problem, membership in a finitely generated left ideal is undecidable.
origin: native
compute: S finitely generated and M finitely presented over an ELA ring; or S=ker f with decidable equality in the target.
engines: Oscar: in, represents_element (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; SymPy: contains (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; Macaulay2: x % S ; AbstractAlgebra: in (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Submodule.jl)
formal: mathlib Submodule.mem_span
needs: 028.forget 025.solution-fibre
test: (2,4) in Z(1,2). not: (1,2) in Z(2,4).
from: api:028-A03 leaf:028-r03 api:028-A06 leaf:028-r06 ; Mathlib, the declaration under formal

### 028.order
kind: functor
statement: S<=T iff im S is contained in im T iff S->M factors through T->M, uniquely. Sub(M) is a poset, an object of 008.
as-functor: Mod_R->posets, M|->Sub(M), with direct images.
why: none
origin: native
compute: S finitely generated and membership in T decidable.
engines: Oscar: issubset, is_subset (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; SymPy: is_submodule (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; CAP: IsDominating (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Macaulay2: isSubset (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/isSubset-doc.m2)
formal: mathlib IsMemLE.le_iff_mem_imp_mem, Submodule.inclusion ; new for the uniqueness of the factorization as a statement on subobjects
needs: 028.membership 008.poset
test: 6Z<=2Z. not: 2Z and 3Z are comparable.
from: api:028-A04 leaf:028-r04 ; Mathlib, the declaration under formal

### 028.inclusion-map
kind: method
statement: For S<=T the unique linear S->T over M.
as-functor: The action on arrows of dom restricted to the fibre Sub(M)->Mod_R.
why: none
origin: derived 028.order 025.kernel
compute: each generator of S is written in terms of T by 025.choose-solution; the result does not depend on choices.
engines: Macaulay2: inducedMap (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/inducedMap-doc.m2) ; CAP: LiftAlongMonomorphism (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib Submodule.inclusion
needs: 028.order 028.domain
test: 6Z->2Z. not: there is an inclusion map when only an abstract mono S->T exists.
from: api:028-A05 leaf:028-r05 ; Mathlib, the declaration under formal

### 028.equality
kind: decision
statement: S=T iff S<=T and T<=S; equivalently the same elements.
as-functor: Isomorphism in the fibre over M; equality in the set Sub(M).
why: none
origin: derived 028.order
compute: both containments, for finitely generated submodules over an ELA ring; or comparing reduced Groebner, respectively Hermite, bases.
engines: Oscar: == (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; CAP: IsEqualAsSubobjects (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; AbstractAlgebra: == (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Submodule.jl)
formal: mathlib Submodule.ext
needs: 028.order
test: <4,6>=<2> in Z. not: 2Z=3Z because they are isomorphic.
from: api:028-A03 leaf:028-r03 api:028-A07 leaf:028-r07 ; Mathlib, the declaration under formal

### 028.bottom-top
kind: method
statement: 0->M and id_M are the least and greatest elements of Sub(M).
as-functor: Two natural points of Sub: 0 is preserved by direct images, M by inverse images.
why: none
origin: native
compute: total; S=M is decided on generators of M.
engines: none
formal: mathlib Submodule.mem_bot, Submodule.mem_top
needs: 028.order 025.zero-module
test: Sub(M) has one element iff M=0. not: f(M)=N for all f:M->N.
from: api:028-A04 leaf:028-r04 ; Mathlib, the declaration under formal

### 028.intersection
kind: method
statement: S∩T=S x_M T, and the intersection of any family of submodules, that of the empty family being M.
as-functor: Meet in Sub(M); f^{-1} preserves it.
why: Infinite families are allowed; a computed answer needs a finite family (computability).
origin: derived 025.pullback 025.limit
compute: finitely generated S,T over an ELA ring: a syzygy computation. It need not be finitely generated in general.
engines: Oscar: intersect (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; SymPy: intersect (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; AbstractAlgebra: intersect (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/InvariantFactorDecomposition.jl) ; QPA: IntersectionOfSubmodules (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib Submodule.mem_inf
needs: 025.pullback 025.limit 028.order
test: 4Z∩6Z=12Z. not: f(S∩T)=f(S)∩f(T) (Z^2->Z by a+b, S=Z(1,0), T=Z(0,1)).
from: api:028-A04 leaf:028-r04 api:028-A10 leaf:028-r10 ; Mathlib, the declaration under formal

### 028.sum
kind: method
statement: S+T={s+t}=im(S+T->M), and for a family the image of the direct sum, i.e. all finite sums.
as-functor: Join in Sub(M); direct images preserve it.
why: Each element uses finitely many terms, as in 025.direct-sum; the family may be infinite.
origin: derived 025.direct-sum 025.image
compute: union of generating sets, for all R.
engines: Oscar: + (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; SymPy: union (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; Magma: + (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; QPA: SumOfSubmodules (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib Submodule.mem_sup
needs: 025.direct-sum 025.image 028.order
test: 4Z+6Z=2Z. not: U(S+T)=U(S) union U(T).
from: api:028-A04 leaf:028-r04 api:028-A08 leaf:028-r08 ; Mathlib, the declaration under formal

### 028.lattice
kind: theorem
statement: Sub(M) is a complete lattice, with meets 028.intersection and joins 028.sum; it is modular: S<=U implies (S+T)∩U=S+(T∩U); directed joins are unions and commute with finite meets; it is algebraic with compact elements the finitely generated submodules.
as-functor: Mod_R->complete lattices with join-preserving maps; contravariant with meet-preserving f^{-1}.
why: Finite meets with directed joins (truth): in Z, the intersection of all p^nZ+qZ is Z and the intersection of the p^nZ plus qZ is qZ, so infinite meets do not distribute over joins.
origin: native
compute: finite lattice operations as above.
engines: Magma: SubmoduleLattice (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) for finite modules ; GAP: MTX.BasesSubmodules (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: submodules (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl)
formal: mathlib Submodule.completeLattice, Submodule.instIsModularLattice, Submodule.fg_iff_compact
needs: 028.intersection 028.sum 028.bottom-top
test: Sub(Z/12) is the divisor lattice of 12. not: Sub(M) is distributive for all M (three lines in F_2^2).
from: ; Mathlib, the declaration under formal

### 028.modular-isomorphism
kind: comparison
statement: (S+T)/T=S/(S∩T), s+T<-|s+(S∩T). Hence for finite length: length(S+T)+length(S∩T)=length S+length T, and the square of inclusions from S∩T through S and T to S+T is both a pullback and a pushout.
as-functor: Natural for maps of pairs (S,T).
why: Finite length only for the numerical formula, where subtraction of infinite values has no meaning.
origin: derived 025.coimage-image 028.intersection 028.sum
compute: explicit.
engines: none
formal: mathlib LinearMap.quotientInfEquivSupQuotient
needs: 025.coimage-image 028.intersection 028.sum
test: (4Z+6Z)/6Z=4Z/12Z=Z/3. not: S+T is the direct sum of S and T.
from: ; Mathlib LinearAlgebra/Isomorphisms.lean

### 028.span
kind: constructor
statement: For a subset or family a:X->U(M), span(a)=im(R^(X)->M)= all finite combinations = the least submodule containing a.
as-functor: Left adjoint of 028.forget on fibres, Powerset(U(M))->Sub(M); natural for f:M->N: f(span A)=span f(A).
why: Finite combinations because only finite sums exist; X may be infinite.
origin: derived 025.free-forgetful-adjunction 025.image
compute: X finite: stored as generators, always. Infinite X: representable, membership semidecidable.
engines: Oscar: sub (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Magma: sub (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; SymPy: submodule (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; AbstractAlgebra: sub (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Submodule.jl) ; Macaulay2: image
formal: mathlib Submodule.span
needs: 025.free-forgetful-adjunction 025.image 028.forget
test: span(empty)=0, span(4,6)=2Z. not: span(A∩B)=span(A)∩span(B).
from: m:modules:matrix api:028-A01 leaf:028-r01 api:028-A06 leaf:028-r06 api:028-A07 leaf:028-r07 api:028-A10 leaf:028-r10 ; Mathlib, the declaration under formal

### 028.coefficients
kind: method
statement: For y in span(a), a coefficient function c in R^(X) with sum c(x)a(x)=y; the set of all c is a torsor under the relation module of a. A chosen c is extra data.
as-functor: Fibre of R^(X)->M over y (025.solution-fibre).
why: none
origin: derived 025.solution-fibre 025.free-forgetful-adjunction
compute: X finite, ELA ring.
engines: SymPy: in_terms_of_generators (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; Oscar: coordinates (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; Macaulay2: y // S
formal: mathlib Finsupp.mem_span_range_iff_exists_finsupp
needs: 025.solution-fibre 025.free-forgetful-adjunction 028.span
test: 2=2·4-1·6. not: the coefficients are unique (2=-1·4+1·6).
from: api:028-A06 leaf:028-r06 ; Mathlib, the declaration under formal

### 028.map
kind: method
statement: For f:M->N and S<=M, f(S)={f(s)}=im(f i).
as-functor: Opcartesian transport; f(S)<=T iff S<=f^{-1}(T).
why: none
origin: derived 025.image 025.compose
compute: images of generators, for all R.
engines: AbstractAlgebra: image (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/ModuleHomomorphism.jl) ; Oscar: image (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl)
formal: mathlib Submodule.map
needs: 025.image 025.compose 028.ambient
test: (Z->Z/6)(4Z)=2Z/6. not: f(f^{-1}(T))=T for all f.
from: api:028-A05 leaf:028-r05 ; Mathlib, the declaration under formal

### 028.comap
kind: method
statement: For f:M->N and T<=N, f^{-1}(T)=M x_N T={x: f(x) in T}=ker(M->N/T).
as-functor: Cartesian transport N|->Sub(N), contravariant; preserves all meets.
why: none
origin: derived 025.pullback
compute: kernel of M->N/T over an ELA ring.
engines: AbstractAlgebra: preimage (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/ModuleHomomorphism.jl) ; Oscar: preimage (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl)
formal: mathlib Submodule.comap
needs: 025.pullback 025.kernel 025.quotient
test: (Z->Z/6)^{-1}(2Z/6)=2Z. not: f^{-1}(S+T)=f^{-1}(S)+f^{-1}(T) for all f (diagonal Z->Z^2 and the axes).
from: api:028-A05 leaf:028-r05 ; Mathlib, the declaration under formal

### 028.map-comap-adjunction
kind: theorem
statement: f(S)<=T iff S<=f^{-1}(T); f^{-1}(f(S))=S+ker f; f(f^{-1}(T))=T∩im f. For onto f, T|->f^{-1}(T) is an isomorphism from Sub(N) to the submodules containing ker f.
as-functor: Adjunction f(-) -| f^{-1} between posets; it satisfies f(S)∩T=f(S∩f^{-1}(T)).
why: none
origin: derived 028.map 028.comap
compute: as the two parts.
engines: none
formal: mathlib Submodule.map_le_iff_le_comap, Submodule.comap_map_eq, Submodule.map_comap_eq
needs: 028.map 028.comap 028.order
test: Submodules of Z/12 = submodules of Z containing 12Z. not: f(f^{-1}(T))=T for f that is not onto (2:Z->Z, T=Z).
from: api:028-A05 leaf:028-r05 ; Mathlib, the declaration under formal

### 028.complement
kind: decision
statement: C is a complement of S in M if S∩C=0 and S+C=M. Decide existence and give the set of complements, which is empty or a torsor under Hom(M/S,S). It exists iff S->M has a retraction iff M->M/S has a section.
as-functor: Set-valued functor on isomorphisms of pairs (S in M).
why: none
origin: derived 025.split-sequence
compute: solving one linear system in Hom(M/S,M), for finitely presented modules over a commutative ELA ring or a finite-dimensional algebra.
engines: Magma: HasComplement, Complements (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Sage: split (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/morphism.py)
formal: mathlib Submodule.quotientEquivOfIsCompl
needs: 025.split-sequence 028.intersection 028.sum 025.quotient
test: Complements of Z(1,0) in Z^2 are Z(a,1), a in Z. not: 2Z has a complement in Z.
from: api:028-A09 leaf:028-r09 ; Mathlib, the declaration under formal

### 028.projection-along
kind: method
statement: For M=S+C direct, the idempotent e with image S and kernel C; e is linear and determined by the pair.
as-functor: Bijection of 025.idempotent-splitting.
why: none
origin: derived 025.idempotent-splitting
compute: solve x=s+c.
engines: none
formal: mathlib Submodule.projection
needs: 025.idempotent-splitting 028.complement
test: Along Z(1,1) onto Z(1,0): (a,b)|->(a-b,0). not: the projection depends only on S.
from: ; Mathlib, the declaration under formal

### 028.independence
kind: method
statement: A family (S_i) is independent if sum of the S_i in M is direct: S_i∩sum_{j≠i}S_j=0 for all i, equivalently sum_i S_i->M from the direct sum is injective.
as-functor: Predicate on families in Sub(M), stable under subfamilies and injective maps.
why: none
origin: derived 025.direct-sum 025.is-injective
compute: finite families of finitely generated submodules, ELA ring.
engines: none
formal: mathlib iSupIndep, DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top
needs: 025.direct-sum 025.is-injective 028.intersection
test: 2Z/6 and 3Z/6 in Z/6. not: pairwise zero intersections suffice (three lines in K^2).
from: ; Mathlib, the declaration under formal

### 028.colon
kind: method
statement: For submodules S,T of M: (S:T)={r in R: rT<=S}=Ann((S+T)/S), a two-sided ideal when S,T are submodules. For an ideal I of commutative R: (S:_M I)={x in M: Ix<=S}.
as-functor: Order reversing in T and preserving in S.
why: Commutativity for (S:_M I) with I generated by elements (truth): see 025.torsion-by-set.
origin: derived 025.annihilator 025.torsion-by-set 025.quotient
compute: finitely generated over a commutative ELA ring.
engines: SymPy: module_quotient (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; Macaulay2: quotient
formal: mathlib Submodule.colon
needs: 025.annihilator 025.torsion-by-set 025.quotient
test: (4Z:6Z)=2Z. not: (S:T)T=S for all S<=T (S=Z/2 x 0 in T=(Z/2)^2: (S:T)T=0).
from: ; Mathlib, the declaration under formal

### 028.saturation
kind: method
statement: For S in M and commutative R, sat(S)={x: rx in S for some regular r}, the inverse image of tors(M/S). It is the least T containing S with M/T torsion-free.
as-functor: Closure operator on Sub(M), f(sat S)<=sat(f S).
why: Commutativity as in 025.torsion.
origin: derived 025.torsion 028.comap
compute: finitely generated over a PID by diagonalization; over a domain R with fraction field K and M free: (K S)∩M.
engines: Hecke: saturate for integer matrices ; Oscar: saturation by an ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl)
formal: mathlib Submodule.torsion (torsion submodule of the quotient, commutative R) ; new for the saturation and its minimality
needs: 025.torsion 028.comap 025.quotient
test: sat(Z(2,4))=Z(1,2). not: sat(S+T)=sat(S)+sat(T) (Z(1,1), Z(1,-1) in Z^2).
from: api:028-A08 leaf:028-r08 ; Mathlib, the declaration under formal

### 028.is-saturated
kind: decision
statement: S=sat(S), equivalently M/S torsion-free; also called primitive or pure over a PID.
as-functor: Predicate on Sub(M), stable under intersections and inverse images.
why: Commutative R as in 025.torsion. The word pure agrees with 025.pure-submodule over a PID or Prufer domain only (truth): R(y,-x) in R^2 over R=K[x,y] is saturated and not pure, since the quotient (x,y) is not flat.
origin: derived 028.saturation
compute: as 028.saturation.
engines: none
formal: mathlib Module.IsTorsionFree
needs: 028.saturation
test: Z(1,2) in Z^2 is saturated. not: M/S is free whenever S is saturated, for all commutative domains (R=K[x,y], S=R(y,-x) in R^2, M/S=(x,y)).
from: api:028-A08 leaf:028-r08 ; Mathlib, the declaration under formal

### 028.saturation-by-set
kind: method
statement: For a multiplicative set T or an ideal I of commutative R: {x: tx in S for some t in T}, and (S:I^infinity)={x: I^n x<=S for some n}. The first is the contraction of T^{-1}S.
as-functor: Closure operators on Sub(M) (for I finitely generated in the second case, idempotent).
why: I finitely generated (truth of idempotence): for infinitely generated I the operation can grow when repeated.
origin: derived 025.localization-subobjects 025.primary-component
compute: iterate colon until stationary, for noetherian M.
engines: Oscar: saturation (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: saturate
formal: mathlib Submodule.localized₀ (T^{-1}S; its Submodule.comap along the localization map is the first saturation) ; new for the elementwise form and for (S:I^infinity)
needs: 025.localization-subobjects 025.primary-component 028.colon
test: (12Z:2^infinity)=3Z. not: it terminates for all R and M.
from: ; Mathlib, the declaration under formal

### 028.product-with-ideal
kind: method
statement: For a two-sided or left ideal I and S<=M: IS=span{ax: a in I, x in S}, with I(JS)=(IJ)S, (I+J)S=IS+JS. For two-sided I, M/IM=R/I tensor M.
as-functor: Action of the monoid of ideals on Sub(M), preserving joins in each variable.
why: none
origin: native
compute: products of generators.
engines: SymPy: multiply_ideal (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; Oscar: * (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl)
formal: mathlib Submodule.smul_mem_smul
needs: 028.span 047.product
test: 2(Z/8)=2Z/8. not: I(S∩T)=IS∩IT.
from: ; Mathlib, the declaration under formal

### 028.cyclic-submodule
kind: method
statement: Rx={rx}=R/Ann(x) for x in M.
as-functor: Elements category of U->Subobjects(Mod_R).
why: none
origin: derived 025.represented-by-regular 025.image
compute: total; membership is a linear system.
engines: none
formal: mathlib Ideal.quotTorsionOfEquivSpanSingleton
needs: 025.represented-by-regular 025.image 025.point-annihilator
test: Z·2 in Z/6 has order 3. not: every submodule of a cyclic module is cyclic ((x,y) in K[x,y]).
from: ; Mathlib, the declaration under formal

### 028.maximal-submodule
kind: method
statement: S<M is maximal iff M/S is simple. If M is finitely generated every proper submodule lies in a maximal one.
as-functor: Coatoms of Sub(M); M|->maximal submodules is contravariant for epimorphisms.
why: Finite generation (truth): Q over Z has none. The existence uses Zorn's lemma.
origin: native
compute: finite or finite-dimensional M: MeatAxe; the list may be infinite over infinite fields.
engines: GAP: MTX.BasesMaximalSubmodules (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: maximal_submodules (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; Magma: MaximalSubmodules (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib isSimpleModule_iff_isCoatom, Module.Finite.instIsCoatomicSubmodule (finitely generated: every proper submodule lies in a maximal one)
needs: 025.simple 028.order 025.quotient
test: Maximal submodules of Z are pZ. not: Z[1/p]/Z has a maximal submodule.
from: ; Mathlib, the declaration under formal

### 028.minimal-submodule
kind: method
statement: S is minimal iff S is simple. Every nonzero artinian module has one.
as-functor: Atoms of Sub(M); preserved by monomorphisms.
why: Artinian (truth, sufficient): Z has none.
origin: native
compute: as 028.maximal-submodule.
engines: GAP: MTX.BasesMinimalSubmodules (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: minimal_submodules (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; Magma: MinimalSubmodules (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib isSimpleModule_iff_isAtom, WellFoundedLT.isStronglyAtomic, IsStronglyAtomic.isAtomic (IsArtinian is WellFoundedLT of the submodules: every nonzero submodule contains a minimal one)
needs: 025.simple 028.order
test: The minimal submodules of Z/12 are 6Z/12 and 4Z/12. not: finitely many exist in every finite length module (K^2, K infinite).
from: ; Mathlib, the declaration under formal

### 028.all-submodules
kind: method
statement: The lattice Sub(M). If M is finite and listed, Sub(M) is a finite listed set. Otherwise an enumeration is extra data, and one exists only if Sub(M) is countable.
as-functor: Core(Mod_R)->Core(lattices).
why: Finite M (truth): Sub(M) is uncountable already for M=Q over Z. Listed M (computability): the submodules are found from the elements.
origin: native
compute: finite listed M with the action of R given by the maps of finitely many ring generators of R, or by a list of R: the cyclic submodules by closure, then all sums of cyclic submodules.
engines: Magma: Submodules (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Hecke: submodules (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; GAP: MTX.BasesSubmodules (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; QPA: AllSubmodulesOfModule (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib Submodule, Submodule.completeLattice ; new for the listed finite set of submodules
needs: 028.lattice 046.enumeration
test: |Sub(F_2^2)|=5. not: Sub(M) is finite when M is finitely generated (Z).
from: m:based:subspaces ; Mathlib, the declaration under formal

### 028.annihilator-duality
kind: comparison
statement: S^perp={phi in M^*: phi(S)=0}=(M/S)^*, and for W<=M^*, W_perp={x: phi(x)=0 for all phi in W}. S<=W_perp iff W<=S^perp. (S+T)^perp=S^perp∩T^perp.
as-functor: Antitone Galois connection between Sub(M) and Sub(M^*), M^* as right module.
why: none
origin: derived 025.dual 025.hom-left-exact
compute: finitely generated over an ELA ring: kernels.
engines: none
formal: mathlib Submodule.dualAnnihilator, Submodule.dualCoannihilator, Submodule.dualAnnihilator_gc, Submodule.dualQuotEquivDualAnnihilator (commutative R) ; new for a noncommutative ring
needs: 025.dual 025.hom-left-exact 028.intersection
test: (Z(2,0))^perp=Z e_2^*, and its _perp is Z(1,0). not: (S^perp)_perp=S for all S and R.
from: ; Mathlib, the declaration under formal

### 028.rank
kind: functor
statement: rank(S)=030.rank(dom S). For a commutative domain rank(S)+rank(M/S)=rank(M); for submodules S<=T, rank S<=rank T for all R.
as-functor: Core(Subobjects(Mod_R))->discrete cardinals; it factors through 028.domain.
why: Domain for additivity (truth): see 027.rank-nullity.
origin: derived 028.domain 030.rank
compute: as 030.rank.
engines: none
formal: mathlib Submodule.rank_quotient_add_rank
needs: 028.domain 030.rank 025.quotient
test: rank(2Z in Z)=1. not: rank S=rank M implies S=M.
from: api:028-A03 leaf:028-r03 ; Mathlib, the declaration under formal

### 028.primary-decomposition
kind: decision
statement: For commutative noetherian R and finitely generated M, every S<M is a finite intersection of submodules Q_i with Ass(M/Q_i)={p_i}; in an irredundant one with distinct p_i, {p_i}=Ass(M/S), and Q_i is unique for p_i minimal.
as-functor: The set of isolated components is an invariant of (S in M) for isomorphisms of pairs; embedded ones are choices.
why: Noetherian and finitely generated (truth): the ideal 0 in the ring of continuous functions on [0,1] has no primary decomposition.
origin: native
compute: modules over polynomial rings over fields with factorization, and over Z.
engines: Singular: modDec, GTZmod (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/mprimdec.lib) ; Macaulay2: primaryDecomposition
formal: mathlib Submodule.isLasker (Lasker–Noether), Submodule.IsLasker.exists_isMinimalPrimaryDecomposition, Submodule.IsMinimalPrimaryDecomposition.image_radical_eq_associated_primes (first uniqueness), Submodule.IsMinimalPrimaryDecomposition.comap_localized₀_eq_iInf (second uniqueness) ; Submodule.IsPrimary is defined by √Ann(M/Q), new for the comparison with Ass(M/Q)={p}
needs: 025.associated-primes 028.intersection
test: 12Z=4Z∩3Z. not: embedded components are unique ((x^2,xy)=(x)∩(x^2,y)=(x)∩(x^2,xy,y^2)).
from: ; Mathlib, the declaration under formal

### 028.goursat
kind: comparison
statement: Submodules W of M x N correspond to (S'<=S<=M, T'<=T<=N, isomorphism S/S'->T/T'), where S,T are the projections and S'=W∩M, T'=W∩N.
as-functor: Bijection, natural for isomorphisms; linear maps with domain a submodule are the W with T'=0 (graphs).
why: none
origin: derived 028.intersection 028.map 025.quotient
compute: finitely generated over an ELA ring.
engines: none
formal: mathlib Submodule.goursat (every W has such data), Submodule.goursatFst, Submodule.goursatSnd (S', T') ; new for the bijection
needs: 028.intersection 028.map 025.quotient
test: The diagonal of Z^2 gives S=T=Z, S'=T'=0, identity. not: W=(W∩M)+(W∩N).
from: ; Mathlib, the declaration under formal

### 028.invariant-submodules
kind: method
statement: For a set E of endomorphisms of M, Sub_E(M)={S: e(S)<=S for all e in E}; it is the lattice of submodules of M over the ring R<E> generated, and a complete sublattice of Sub(M).
as-functor: Sublattice inclusion; for E=End(M) the fully invariant submodules, among them soc, rad, tors.
why: none
origin: derived 025.from-action 028.map
compute: E finite, M finite-dimensional: MeatAxe for the generated algebra.
engines: GAP: MTX.BasesSubmodules (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Magma: Submodules (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib Module.End.invtSubmodule (one endomorphism, a sublattice) ; new for a set of endomorphisms and the ring they generate
needs: 025.from-action 028.map 028.lattice
test: For the swap on Q^2: 0, two lines, Q^2. not: every submodule is invariant.
from: ; Mathlib, the declaration under formal

