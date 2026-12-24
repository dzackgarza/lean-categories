# 027-arrows-modules-r: Linear maps as objects
objects: R-linear maps f:M->N, that is triples (M,N,f), M and N arbitrary modules.
morphisms: from f:M->N to g:M'->N' a pair (a:M->M', b:N->N') with g a=b f; pairs compose componentwise.
kind: both-none
paired-with: none
equality: f and g as objects are compared by isomorphisms (a,b) with a,b bijective. That is different from f=g in Hom(M,N) (025.map-equality) and from equality of matrices. Two parallel arrows can be isomorphic and unequal: 1 and -1 on Z.
forgets-to: 027.domain, 027.codomain (to Mod_R); 028 receives 027.kernel and 027.image, 048 receives 027.cokernel and 027.coimage
parallel-routes: Arr(Mod_R) -> Mod_R through domain or codomain: `two functors 027.domain 027.codomain`, related by the natural transformation 027.tautological. Kernel then domain in 028 against the kernel object of 025: `cell 027.kernel-cell`. Coimage then codomain in 048 against image then domain in 028: `cell 027.coimage-image`.

### 027.arrow
kind: constructor
statement: From a linear map f:M->N the object f.
as-functor: Bijection between morphisms of Mod_R and objects of Arr(Mod_R)=[{0->1},Mod_R]; a sum over (M,N) of the sets Hom_R(M,N).
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Arrow
needs: 025.linear-map
test: id_Z and 2:Z->Z are different, non-isomorphic objects. not: an object of Arr(Mod_R) is a matrix.
from: m:modules:quotient_map m:modules:lift_map api:027-A01 leaf:027-r01 ; Mathlib, the declaration under formal

### 027.square
kind: constructor
statement: From a:M->M', b:N->N' with ga=bf the morphism (a,b):f->g.
as-functor: Hom_Arr(f,g)=Hom(M,M') x_{Hom(M,N')} Hom(N,N'), a pullback of abelian groups.
why: none
origin: native
compute: the equation ga=bf is 025.map-equality.
engines: CAP: IsCongruentForMorphisms on the two composites (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib CategoryTheory.Arrow.homMk
needs: 027.arrow 025.map-equality 025.pullback
test: (2,1) is a square from 2:Z->Z to 1:Z->Z. not: every pair (a,b) is a square.
from: api:027-A01 leaf:027-r01 ; Mathlib, the declaration under formal

### 027.domain
kind: functor
statement: f:M->N |-> M, (a,b)|->a.
as-functor: Arr(Mod_R)->Mod_R, exact; right adjoint M|->(M->0), left adjoint M|->(id_M).
why: none
origin: native
compute: total.
engines: CAP: Source (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib CategoryTheory.Arrow.leftFunc
needs: 027.square
test: dom(2:Z->Z)=Z. not: dom sees whether f is 0.
from: ; Mathlib, the declaration under formal

### 027.codomain
kind: functor
statement: f|->N, (a,b)|->b.
as-functor: Arr(Mod_R)->Mod_R, exact; left adjoint N|->(0->N), right adjoint N|->(id_N).
why: none
origin: native
compute: total.
engines: CAP: Range (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib CategoryTheory.Arrow.rightFunc
needs: 027.square
test: cod(Z->Z/2)=Z/2. not: cod(f)=im(f).
from: ; Mathlib, the declaration under formal

### 027.tautological
kind: cell
statement: The component at f is f itself, dom(f)->cod(f).
as-functor: Natural transformation dom->cod, not invertible.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Arrow.leftToRight
needs: 027.domain 027.codomain
test: Naturality at (a,b) is ga=bf. not: it is an isomorphism of functors.
from: ; Mathlib, the declaration under formal

### 027.is-abelian
kind: comparison
statement: Arr(Mod_R) is equivalent to left modules over the triangular ring T={(r,0;s,t)}, 2x2 lower triangular over R, by f:M->N |-> M+N as columns with (r,0;s,t)(x,y)=(rx, s f(x)+t y). So it is an abelian category, kernels and cokernels are computed componentwise, and all of 025 applies.
as-functor: Equivalence Arr(Mod_R)->Mod_T.
why: none
origin: native
compute: total.
engines: none
formal: new from 025.from-scalar-operation and 025.product-ring
needs: 027.square 025.from-scalar-operation 025.is-abelian-category
test: (0->R) and (id_R) are the indecomposable projectives for R a field. not: every object of Arr(Mod_K) is projective for a field K (K->0).
from: ; standard theory

### 027.kernel
kind: functor
statement: f|->(ker f->M), (a,b)|->a restricted to ker f->ker g.
as-functor: Arr(Mod_R)->Subobjects(Mod_R) (028).
why: none
origin: derived 025.kernel 028.submodule
compute: as 025.kernel.
engines: CAP: KernelObjectFunctorial (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl)
formal: mathlib CategoryTheory.Limits.kernel.map
needs: 025.kernel 028.submodule 027.square
test: ker(d/dx on Q[x])=Q. not: the kernel functor preserves cokernels (it is left exact).
from: api:025-A07 leaf:025-r07 api:027-A02 leaf:027-r02 api:027-A10 leaf:027-r10 ; Mathlib, the declaration under formal

### 027.kernel-cell
kind: cell
statement: The domain of 027.kernel(f) is the object 025.kernel(f), by the identity.
as-functor: Invertible 2-cell from Domain after 027.kernel to 025.kernel, functors Arr(Mod_R)->Mod_R.
why: none
origin: native
compute: total; two engines returning different generating sets are compared by the unique isomorphism over M.
engines: none
formal: new identity cell between 027.kernel and 025.kernel
needs: 027.kernel 028.domain 025.kernel
test: The two answers agree as subsets of M. not: they agree as lists of generators.
from: ; standard theory

### 027.image
kind: functor
statement: f|->(im f->N), (a,b)|->b restricted to im f->im g.
as-functor: Arr(Mod_R)->Subobjects(Mod_R), left adjoint of 028.inclusion.
why: none
origin: derived 025.image 028.submodule
compute: as 025.image.
engines: CAP: ImageObject (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Oscar: image (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl)
formal: mathlib CategoryTheory.Limits.image.map
needs: 025.image 028.submodule 027.square
test: im(Z-(2,4)->Z^2)=Z(2,4). not: the image functor preserves kernels ((1,0):id_Z->(Z->0) has kernel with image 0, and im(id_Z)->0 has kernel Z).
from: api:025-A08 leaf:025-r08 api:027-A03 leaf:027-r03 ; Mathlib, the declaration under formal

### 027.cokernel
kind: functor
statement: f|->(N->coker f), (a,b)|->the map induced by b.
as-functor: Arr(Mod_R)->Quotients(Mod_R) (048); coker as object functor is left adjoint to N|->(0->N).
why: none
origin: derived 025.cokernel 048.quotient
compute: as 025.cokernel, for M finitely generated and N finitely presented, with no ELA hypothesis.
engines: CAP: CokernelObjectFunctorial (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Oscar: cokernel (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl)
formal: mathlib CategoryTheory.Limits.cokernel.map
needs: 025.cokernel 048.quotient 027.square
test: coker(n:Z->Z)=Z/n. not: coker is exact (it is right exact).
from: api:027-A04 leaf:027-r04 api:027-A10 leaf:027-r10 ; Mathlib, the declaration under formal

### 027.coimage
kind: functor
statement: f|->(M->M/ker f), (a,b)|->the map induced by a.
as-functor: Arr(Mod_R)->Quotients(Mod_R), right adjoint of 048.inclusion-in-arrows.
why: none
origin: derived 027.kernel 048.quotient
compute: as 025.kernel and 025.quotient.
engines: CAP: CoimageObject (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib CategoryTheory.Abelian.coimage
needs: 027.kernel 048.quotient
test: coim(Z->Z/6)=Z/6 as quotient of Z. not: coim(f) is a subobject of M.
from: api:025-A08 leaf:025-r08 api:027-A05 leaf:027-r05 ; Mathlib, the declaration under formal

### 027.coimage-image
kind: cell
statement: M/ker f->im f, natural in f, with p, the comparison c and i composing to f: i c p=f.
as-functor: Invertible 2-cell from Codomain after 027.coimage to Domain after 027.image, functors Arr(Mod_R)->Mod_R.
why: none
origin: derived 025.coimage-image
compute: as 025.coimage-image.
engines: none
formal: mathlib LinearMap.quotKerEquivRange
needs: 025.coimage-image 027.coimage 027.image 048.codomain 028.domain
test: For Z->Z/6-3->Z/6 it is Z/2->3Z/6. not: the comparison is an identity of sets.
from: api:027-A05 leaf:027-r05 ; Mathlib, the declaration under formal

### 027.induced-on-kernel-image
kind: map
statement: For a square (a,b):f->g: ker f->ker g, im f->im g, coker f->coker g, coim f->coim g, all compatible. If a,b are mono so are the maps on kernels and images; if a,b are epi so are the maps on cokernels and images.
as-functor: Action on morphisms of the four functors; the extra statements are not symmetric.
why: none
origin: derived 027.kernel 027.image 027.cokernel 027.coimage
compute: restriction or descent on generators.
engines: none
formal: mathlib CategoryTheory.Limits.kernel.map
needs: 027.kernel 027.image 027.cokernel 027.coimage
test: For (1,0):id_Z->(Z->0) the kernels map by 0->Z and the images by Z->0. not: a,b epi implies ker f->ker g epi.
from: api:027-A06 leaf:027-r06 api:027-A11 leaf:027-r11 ; Mathlib, the declaration under formal

### 027.kernel-cokernel-sequence
kind: theorem
statement: For f:M->N, g:N->P: 0->ker f->ker gf->ker g->coker f->coker gf->coker g->0 is exact, the middle map being ker g->N->coker f.
as-functor: Natural in the composable pair (f,g).
why: none
origin: derived 025.snake-lemma
compute: each map is explicit; no lifting is needed.
engines: none
formal: mathlib CategoryTheory.kernelCokernelCompSequence
needs: 025.snake-lemma 025.kernel 025.cokernel
test: f=2,g=3 on Z: 0->Z/2->Z/6->Z/3->0. not: coker(gf)=coker(g)+coker(f) (f=g=2: Z/4).
from: ; Mathlib, the declaration under formal

### 027.lift
kind: decision
statement: Given f:M->N and h:T->N decide whether h=f u for some u:T->M; the solutions form a torsor under Hom(T,ker f). Necessary: im h in im f; sufficient if T is projective.
as-functor: Fibre of f_*:Hom(T,M)->Hom(T,N) over h, a functor from pairs (f,h) to sets.
why: im h in im f is not sufficient in general (truth): id of Z/2 along Z->Z/2.
origin: derived 025.solution-fibre 025.natural-pairing
compute: T=<x_1..x_n|relations>, M finitely presented, commutative ELA ring: a linear system in M^n; for noncommutative finite-dimensional algebras over K, over K.
engines: CAP: Lift, IsLiftable (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; QPA: LiftingMorphismFromProjective (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/morphism.py)
formal: mathlib Module.projective_lifting_property
needs: 025.solution-fibre 025.natural-pairing 025.kernel
test: 4:Z->Z lifts along 2 by 2. not: id:Z/2->Z/2 lifts along Z/4->Z/2.
from: api:027-A13 leaf:027-r13 ; Mathlib, the declaration under formal

### 027.colift
kind: decision
statement: Given f:M->N and h:M->T decide whether h=v f for some v:N->T; the solutions form a torsor under Hom(coker f,T). Necessary: ker f in ker h; sufficient if T is injective or f is onto.
as-functor: Fibre of f^*:Hom(N,T)->Hom(M,T) over h.
why: The kernel condition alone fails (truth): id_Z along 2:Z->Z.
origin: derived 025.solution-fibre 025.natural-pairing
compute: as 027.lift.
engines: CAP: Colift, IsColiftable (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib Module.Injective
needs: 025.solution-fibre 025.natural-pairing 025.cokernel
test: Z->Z/2 extends along 3:Z->Z. not: Z->Z/2 extends along 2:Z->Z.
from: api:027-A13 leaf:027-r13 ; Mathlib, the declaration under formal

### 027.solution-fibre
kind: functor
statement: For f as object and y in cod(f), Sol(f,y) of 025.solution-fibre; a square (a,b) sends Sol(f,y) to Sol(g,b(y)) by a.
as-functor: From the category of elements of U cod to Sets.
why: none
origin: derived 025.solution-fibre
compute: as 025.solution-fibre.
engines: none
formal: mathlib CategoryTheory.Limits.pullback.map
needs: 025.solution-fibre 027.square 027.codomain
test: For f=2:Z->Z, Sol(f,4)={2} and Sol(f,1) is empty. not: a maps Sol(f,y) onto Sol(g,b(y)).
from: api:027-A12 leaf:027-r12 ; Mathlib, the declaration under formal

### 027.rank
kind: functor
statement: rank(f)=030.rank(im f), a cardinal.
as-functor: Core(Arr(Mod_R))->discrete cardinals; 030.rank after the domain of 027.image.
why: none
origin: derived 027.image 030.rank
compute: finitely presented over a PID or a computable field: elimination.
engines: Oscar: rank of the image ; AbstractAlgebra: rank (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Module.jl)
formal: mathlib LinearMap.rank
needs: 027.image 030.rank
test: rank(Z^2-(1,2)->Z)=1. not: rank(f+g)=rank f+rank g.
from: api:027-A07 leaf:027-r07 ; Mathlib, the declaration under formal

### 027.nullity
kind: functor
statement: nullity(f)=030.rank(ker f).
as-functor: Core(Arr(Mod_R))->discrete cardinals.
why: none
origin: derived 027.kernel 030.rank
compute: as 027.rank.
engines: none
formal: mathlib Module.rank, LinearMap.ker (their composite)
needs: 027.kernel 030.rank
test: nullity(Q[x]-d/dx->Q[x])=1. not: nullity 0 implies injective (Z/2->0 over Z).
from: api:027-A07 leaf:027-r07 ; Mathlib, the declaration under formal

### 027.corank
kind: functor
statement: corank(f)=030.rank(coker f).
as-functor: Core(Arr(Mod_R))->discrete cardinals.
why: none
origin: derived 027.cokernel 030.rank
compute: as 027.rank.
engines: none
formal: mathlib Module.rank, LinearMap.range (rank of the quotient by the range)
needs: 027.cokernel 030.rank
test: corank(d/dx on Q[x])=0. not: corank 0 implies onto (2 on Z).
from: api:027-A07 leaf:027-r07 ; Mathlib, the declaration under formal

### 027.rank-nullity
kind: theorem
statement: If R is a commutative domain, or a left Ore domain, then rank M=rank f+nullity f and rank N=rank f+corank f for all f:M->N, as cardinals.
as-functor: The cardinal rank is additive on short exact sequences.
why: Domain (truth): over Z/4, 0->2Z/4->Z/4->Z/2->0 has ranks 0,1,0. The second formula for infinite cardinals does not determine corank by subtraction.
origin: derived 025.coimage-image 030.rank
compute: total.
engines: none
formal: mathlib LinearMap.rank_range_add_rank_ker
needs: 025.coimage-image 030.rank 027.rank 027.nullity 027.corank
test: On Z^3-(1,1,1)->Z: 3=1+2. not: f:M->M with nullity 0 has corank 0 (the shift on K^(N)).
from: api:027-A07 leaf:027-r07 ; Mathlib LinearAlgebra/Dimension/RankNullity.lean

### 027.index
kind: functor
statement: For f:M->N, index(f)=card(coker f), a cardinal; f has finite index if it is finite. index(gf)=index(g)index(f) if g is injective.
as-functor: Core(Arr(Mod_R))->discrete cardinals: cokernel, underlying set, 002.cardinality.
why: g injective (truth): for f=2 on Z and g:Z->0, index(gf)=1 and index(g)index(f)=2.
origin: derived 025.cokernel 025.forget-to-sets
compute: N finitely generated over Z: |det| or product of invariant factors.
engines: none
formal: mathlib Cardinal.mk (of the quotient by LinearMap.range)
needs: 025.cokernel 025.forget-to-sets 002.cardinality
test: index(diag(2,3))=6, index(id)=1. not: the index of f is the difference dim ker - dim coker (that is 027.fredholm-index).
from: api:030-A05 leaf:030-r05 ; Mathlib, the declaration under formal

### 027.fredholm-index
kind: method
statement: If ker f and coker f have finite length, chi(f)=length(ker f)-length(coker f) in Z. chi(gf)=chi(g)+chi(f); for M,N of finite length chi(f)=length(M)-length(N).
as-functor: Homomorphism from the category of such maps to the group Z as one-object category.
why: Finite length makes the difference meaningful (truth).
origin: derived 027.kernel-cokernel-sequence 025.length
compute: finite-dimensional or finitely generated Z-modules with finite kernel and cokernel.
engines: none
formal: mathlib LinearMap.index, LinearMap.index_comp, LinearMap.index_eq_of_finiteDimensional (dimensions instead of lengths, the same sign) ; new for finite length over a general ring, from 027.kernel-cokernel-sequence, 025.length and Module.length_eq_add_of_exact
needs: 027.kernel-cokernel-sequence 025.length
test: The left shift on K^(N) (kernel one-dimensional, onto) has chi=1. not: chi(f)=0 for every endomorphism with finite kernel and cokernel.
from: ; standard theory

### 027.equivalence-and-conjugacy
kind: comparison
statement: Two relations. Equivalence: f=g up to (a,b) with a,b isomorphisms, the isomorphism in Arr(Mod_R). Conjugacy of endomorphisms: a f a^{-1}=g, one a for both sides, the isomorphism of modules over R[t] with t acting by f. Conjugate implies equivalent.
as-functor: Two groupoids: Core(Arr(Mod_R)), and Core of modules with endomorphism=Core(Mod_{R[t]}) for t central.
why: none
origin: native
compute: over a field: equivalence by ranks of ker, im, coker; conjugacy by invariant factors over K[t].
engines: none
formal: mathlib Module.AEval'
needs: 027.square 030.isomorphism 025.from-action
test: 1 and 2 on Q are equivalent. not: 1 and 2 on Q are conjugate.
from: ; Mathlib, the declaration under formal

