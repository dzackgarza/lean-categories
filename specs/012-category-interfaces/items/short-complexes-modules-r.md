# short-complexes-modules-r: Short complexes and short exact sequences
objects: diagrams L-f->M-g->N in Mod_R with gf=0. Short exact sequences are the full subcategory with f injective, g surjective, im f=ker g. A splitting is separate data.
morphisms: triples (a,b,c) of linear maps with b f=f' a and c g=g' b.
kind: both-none
paired-with: short-complexes-modules-r.split, whose objects carry a chosen splitting
equality: isomorphism of diagrams (three isomorphisms). For extensions of N by L a finer relation is used: isomorphisms that are the identity on L and N (short-complexes-modules-r.extension-class).
forgets-to: short-complexes-modules-r.left, .middle, .right to Mod_R; short-complexes-modules-r.first-map and .second-map to 027
parallel-routes: three functors to Mod_R: `two functors short-complexes-modules-r.left short-complexes-modules-r.middle`, and .right is a third. Homology as ker/im and as im inside coker f: `cell short-complexes-modules-r.homology-self-dual`.

### short-complexes-modules-r.short-complex
kind: constructor
statement: From f:L->M, g:M->N with gf=0.
as-functor: Additive functors from the category 0->1->2 with zero composite to Mod_R.
why: none
origin: native
compute: gf=0 is 025.map-equality.
engines: Macaulay2: complexes (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes)
formal: mathlib CategoryTheory.ShortComplex
needs: 025.map-equality 025.compose
test: Z-4->Z->Z/2. not: Z-2->Z-2->Z.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.left
kind: functor
statement: (L->M->N)|->L.
as-functor: ->Mod_R, exact.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.ShortComplex.π₁
needs: short-complexes-modules-r.short-complex
test: gives Z for 0->Z->Q->Q/Z->0. not: it determines the sequence.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.middle
kind: functor
statement: (L->M->N)|->M.
as-functor: ->Mod_R, exact.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.ShortComplex.π₂
needs: short-complexes-modules-r.short-complex
test: gives Q for the same sequence. not: M=L+N for every exact sequence.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.right
kind: functor
statement: (L->M->N)|->N.
as-functor: ->Mod_R, exact.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.ShortComplex.π₃
needs: short-complexes-modules-r.short-complex
test: gives Q/Z. not: N is a submodule of M.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.first-map
kind: functor
statement: (f,g)|->f.
as-functor: ->027-arrows-modules-r.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.ShortComplex.fFunctor, CategoryTheory.ShortComplex.f
needs: short-complexes-modules-r.short-complex 027.square
test: A map of complexes gives a square on f. not: f is injective for every short complex.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.second-map
kind: functor
statement: (f,g)|->g.
as-functor: ->027-arrows-modules-r.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.ShortComplex.gFunctor, CategoryTheory.ShortComplex.g
needs: short-complexes-modules-r.short-complex 027.square
test: (f,g) short exact is recovered from g as (ker g->M,g). not: from g alone for complexes that are not exact.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.limits-colimits
kind: theorem
statement: Limits and colimits of short complexes are formed componentwise in L, M and N; the category of short complexes is abelian, with kernels, cokernels and images componentwise. The full subcategory of short exact sequences is closed under extensions, products and filtered colimits, is additive, and is not abelian.
as-functor: short-complexes-modules-r.left, .middle and .right are exact, preserve all limits and colimits and jointly reflect isomorphisms.
why: none
origin: derived 025.limit 025.colimit
compute: componentwise as for Mod_R.
engines: none
formal: mathlib CategoryTheory.ShortComplex.isLimitOfIsLimitπ, CategoryTheory.ShortComplex.isColimitOfIsColimitπ
needs: 025.limit 025.colimit short-complexes-modules-r.left short-complexes-modules-r.middle short-complexes-modules-r.right
test: the map (0,1,0) from (0->Z=Z) to (Z=Z->0) has kernel 0->0->Z and cokernel Z->0->0. not: kernels of maps of short exact sequences are short exact.
from: ; Mathlib, Algebra/Homology/ShortComplex/Limits

### short-complexes-modules-r.is-exact
kind: decision
statement: im f=ker g as submodules of M; equivalently homology is 0. Equality of ranks does not suffice.
as-functor: Predicate invariant under isomorphism, reflected by faithfully flat base change.
why: none
origin: derived 025.exact-sequence 028.equality
compute: finitely presented over an ELA ring.
engines: Macaulay2: isExact (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes)
formal: mathlib CategoryTheory.ShortComplex.Exact
needs: 025.exact-sequence 028.equality short-complexes-modules-r.short-complex
test: Z-6->Z->Z/6. not: Z-4->Z->Z/2, although ranks agree.
from: api:027-A08 leaf:027-r08 ; Mathlib, the declaration under formal

### short-complexes-modules-r.short-exact
kind: decision
statement: Exact at M with f injective and g surjective.
as-functor: Full subcategory; an exact category, closed under extensions, products, direct sums, filtered colimits.
why: none
origin: derived short-complexes-modules-r.is-exact 025.is-injective 025.is-surjective
compute: as the three parts.
engines: Macaulay2: isShortExactSequence (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes)
formal: mathlib CategoryTheory.ShortComplex.ShortExact
needs: short-complexes-modules-r.is-exact 025.is-injective 025.is-surjective
test: 0->Z->Q->Q/Z->0. not: the category of short exact sequences is abelian.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.kernel-cokernel-equivalence
kind: comparison
statement: Short exact sequences = monomorphisms = epimorphisms, by (f,g)|->f, inverse f|->(f,coker f), and (f,g)|->g, inverse g|->(ker g,g).
as-functor: Equivalences with 028 and 048.
why: none
origin: derived 048.kernel-correspondence
compute: total.
engines: none
formal: mathlib CategoryTheory.ShortComplex.ShortExact.fIsKernel, CategoryTheory.ShortComplex.ShortExact.gIsCokernel ; new for the two equivalences of categories
needs: 048.kernel-correspondence short-complexes-modules-r.short-exact
test: 2Z in Z <-> Z->Z/2. not: equivalence with arbitrary arrows.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.boundaries-to-cycles
kind: map
statement: j:im f->ker g, the unique map over M; it is injective, and an isomorphism iff exact. L->ker g is its composite with L->im f.
as-functor: Natural transformation of functors to Mod_R.
why: none
origin: derived 028.inclusion-map
compute: as 028.inclusion-map.
engines: none
formal: mathlib imageToKernel, CategoryTheory.ShortComplex.toCycles (the composite L→ker g), CategoryTheory.ShortComplex.exact_iff_epi_toCycles
needs: 028.inclusion-map 025.kernel 025.image short-complexes-modules-r.short-complex
test: 4Z->2Z for Z-4->Z->Z/2. not: it is onto for every complex.
from: api:027-A08 leaf:027-r08 ; Mathlib, the declaration under formal

### short-complexes-modules-r.cycles-opcycles
kind: functor
statement: Z=ker g and Q=coker f, with Z->M->Q; H is the cokernel of L->Z and the kernel of Q->N. Z is left exact and Q is right exact as a functor of the complex, and the composite Z->Q has image H.
as-functor: two additive functors from short complexes to Mod_R with natural maps Z->H->Q.
why: none
origin: derived 025.kernel 025.cokernel
compute: as 025.kernel and 025.cokernel.
engines: none
formal: mathlib CategoryTheory.ShortComplex.cyclesFunctor, CategoryTheory.ShortComplex.opcyclesFunctor
needs: 025.kernel 025.cokernel short-complexes-modules-r.short-complex
test: for Z-4->Z->Z/2: Z=2Z, Q=Z/4, image of Z->Q is 2Z/4Z. not: Z is right exact.
from: ; Mathlib, Algebra/Homology/ShortComplex/LeftHomology and RightHomology

### short-complexes-modules-r.homology
kind: functor
statement: H=ker g/im f, with ker g->H.
as-functor: Short complexes->Mod_R, additive; commutes with direct sums, products and filtered colimits, and with exact functors.
why: none
origin: derived 025.homology
compute: generators ker g, relations im f, ELA ring.
engines: Oscar: homology (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/HomologicalAlgebra.jl) ; Macaulay2: homology (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/homology-doc.m2) ; Singular: homology (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; CAP: HomologyObject (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Sage: homology (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/morphism.py)
formal: mathlib CategoryTheory.ShortComplex.homology
needs: 025.homology short-complexes-modules-r.boundaries-to-cycles
test: Z-4->Z->Z/2 has H=Z/2. not: H is exact in the complex.
from: api:027-A08 leaf:027-r08 api:027-A09 leaf:027-r09 api:027-A12 leaf:027-r12 api:027-A13 leaf:027-r13 ; Mathlib, the declaration under formal

### short-complexes-modules-r.homology-self-dual
kind: cell
statement: ker g/im f -> ker(coker f->N), z+im f|->z+im f, is an isomorphism; also H=im(ker g->coker f).
as-functor: Natural isomorphism of the two constructions.
why: none
origin: derived 025.coimage-image
compute: total; inverse by lifting.
engines: none
formal: mathlib CategoryTheory.ShortComplex.leftRightHomologyComparison
needs: 025.coimage-image short-complexes-modules-r.homology
test: For Z-4->Z->Z/2 both are 2Z/4Z. not: ker g=coker f.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.homology-map
kind: map
statement: (a,b,c) induces H->H', z+im f|->b(z)+im f'. Homotopic maps (b-b'=h g+f' k) induce equal ones.
as-functor: Action of the homology functor on morphisms.
why: none
origin: derived 048.subquotient-map
compute: on generators of ker g.
engines: CAP: HomologyObjectFunctorial (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib CategoryTheory.ShortComplex.homologyMap, CategoryTheory.ShortComplex.Homotopy.homologyMap_congr
needs: 048.subquotient-map short-complexes-modules-r.homology
test: Identity of Z on Z-4->Z->Z/2 to Z-2->Z->Z/2 induces Z/2->0. not: b injective implies the map on H injective.
from: api:027-A09 leaf:027-r09 api:027-A11 leaf:027-r11 ; Mathlib, the declaration under formal

### short-complexes-modules-r.quasi-isomorphism
kind: decision
statement: A map of short complexes is a quasi-isomorphism if H->H' is an isomorphism. These maps contain the isomorphisms and the homotopy equivalences, and satisfy two out of three.
as-functor: the maps inverted by the homology functor.
why: none
origin: derived short-complexes-modules-r.homology-map 025.is-isomorphism
compute: finitely presented over an ELA ring.
engines: none
formal: mathlib CategoryTheory.ShortComplex.QuasiIso
needs: short-complexes-modules-r.homology-map 025.is-isomorphism
test: (0->Z->0) <- (Z-(1,0)->Z^2->0) by the second projection. not: a quasi-isomorphism has a quasi-inverse map of complexes (Z-2->Z->0 to 0->Z/2->0).
from: ; Mathlib, Algebra/Homology/ShortComplex/QuasiIso

### short-complexes-modules-r.split
kind: constructor
statement: A splitting: s:N->M, r:M->L with g s=1, r f=1, f r+s g=1. It is determined by s alone or r alone. Its set is empty or a torsor under Hom(N,L).
as-functor: Objects of the category of split sequences; forgetful functor to short exact sequences.
why: none
origin: derived 025.split-sequence
compute: as 025.split-sequence.
engines: none
formal: mathlib CategoryTheory.ShortComplex.Splitting, CategoryTheory.ShortComplex.Splitting.ext_r, CategoryTheory.ShortComplex.Splitting.ext_s ; new for the torsor under Hom(N,L)
needs: 025.split-sequence short-complexes-modules-r.short-exact
test: L->L+N->N with the canonical maps. not: a splitting is a property without choice (Z->Z^2->Z has infinitely many).
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.pullback-pushout
kind: universal
statement: For 0->L->M->N->0 and h:N'->N the sequence 0->L->M x_N N'->N'->0; for k:L->L' the sequence 0->L'->L'+_L M->N->0. Both are exact, and k_*h^*=h^*k_* up to isomorphism over the ends.
as-functor: (N,L)|->classes of extensions of N by L is a functor Mod_R^op x Mod_R->Sets, contravariant in N by pullback and covariant in L by pushout.
why: none
origin: derived 025.pullback 025.pushout
compute: as these.
engines: none
formal: mathlib CategoryTheory.ShortComplex.ShortExact.pull, CategoryTheory.ShortComplex.ShortExact.push ; new for k_*h^*=h^*k_* and the functor of extension classes
needs: 025.pullback 025.pushout short-complexes-modules-r.short-exact
test: Pulling back 0->Z->Z->Z/2->0 along Z->Z/2 splits. not: pulling back along any map splits.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.extension-class
kind: comparison
statement: Extensions of N by L up to isomorphisms that are the identity on L and N form an abelian group under Baer sum, isomorphic to Ext^1(N,L) by the connecting map applied to id_N. The class is 0 iff the sequence splits.
as-functor: Natural isomorphism of functors Mod_R^op x Mod_R->Ab.
why: none
origin: derived 025.ext 025.ext-long-exact
compute: class of a given sequence: lift a presentation of N; sequence of a given class: a pushout.
engines: Macaulay2: yonedaExtension, yonedaMap (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes) ; Magma: Extension (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html)
formal: mathlib CategoryTheory.ShortComplex.ShortExact.extClass (the class) ; lean-categories LeanCategories/Homological/Extensions.lean (Baer sum of two extensions of modules) ; new for the group of classes, its isomorphism with Ext^1 and the vanishing criterion
needs: 025.ext 025.ext-long-exact short-complexes-modules-r.pullback-pushout short-complexes-modules-r.split
test: Ext^1(Z/3,Z/3)=Z/3: classes 1,2 have isomorphic middle Z/9. not: isomorphic middle terms imply equal classes.
from: ; Mathlib, the declaration under formal

### short-complexes-modules-r.additive-invariants
kind: method
statement: A function v on modules with v(M)=v(L)+v(N) for all short exact sequences: length, rank over a domain, log of cardinality for finite modules. For a finite exact complex the alternating sum is 0.
as-functor: Homomorphisms out of G_0 of the category of modules considered (030.grothendieck-group-class).
why: The values must lie in a group for the alternating sum (truth): infinite values are excluded.
origin: derived 030.grothendieck-group-class
compute: as v.
engines: none
formal: lean-categories LeanCategories.Algebra.IsAdditiveOnShortExact
needs: 030.grothendieck-group-class short-complexes-modules-r.short-exact
test: 0->Z->Z^2->Z->0: 1-2+1=0. not: the number of generators is additive.
from: ; standard theory

