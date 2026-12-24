# 071-modules-over-rings-ext: Modules over varying rings, by extension of scalars
objects: pairs (R,M), the same as in 026.
morphisms: (R,M)->(S,N) is a pair (q:R->S, g:S tensor_R M->N) with g S-linear. The same arrows as in 026 under g(s tensor x)=s f(x); this file is the second presentation of that category, not a second category.
kind: both-none
paired-with: 026-modules-total by the isomorphism 071.comparison-with-cartesian
equality: as in 026; (q,g)=(q',g') iff q=q' and g=g' on the elements 1 tensor x
forgets-to: 071.projection (to Rings); underlying sets only through 071.comparison-with-cartesian
parallel-routes: this category -> Sets directly by (q,g)|->(x|->g(1 tensor x)), or through 026: `cell 071.underlying-cell`. Presentations of an arrow over q as M->q^*N or q_!M->N: `cell 071.comparison-with-cartesian`.

### 071.object
kind: constructor
statement: (R,M).
as-functor: Objects of the covariant Grothendieck construction of R|->Mod_R, q|->q_!.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CommRingCat.moduleCatExtendScalarsPseudofunctor
needs: 025.extension-of-scalars
test: (Z,Z/2). not: objects carry a chosen tensor product.
from: api:071-A01 leaf:071-r01 ; Mathlib, the declaration under formal

### 071.morphism
kind: constructor
statement: From q:R->S and S-linear g:S tensor_R M->N.
as-functor: Hom over q=Hom_S(q_!M,N).
why: none
origin: native
compute: M given by generators X and relations T: g is a function X->N respecting q(T) (025.map-from-generators over S).
engines: none
formal: mathlib ModuleCat.ExtendRestrictScalarsAdj.homEquiv
needs: 071.object 025.extension-of-scalars 025.map-from-generators
test: (Z->Z/3, Z/3 tensor Z/6=Z/3->Z/3). not: a map over Z->Q from (Z,Z/2) to (Q,Q) can be nonzero.
from: api:071-A01 leaf:071-r01 ; Mathlib, the declaration under formal

### 071.compose
kind: method
statement: (p,h)(q,g)=(pq, T tensor_R M=T tensor_S(S tensor_R M)->T tensor_S N->P), for g:q_!M->N, h:p_!N->P, i.e. h p_!(g) after the inverse of 025.extension-composite-cell.
as-functor: Associative because these cells are coherent.
why: none
origin: derived 025.extension-composite-cell 025.compose
compute: total on 1 tensor x: x|->h(1 tensor g(1 tensor x)).
engines: none
formal: mathlib ModuleCat.extendScalarsComp
needs: 071.morphism 025.extension-composite-cell 025.compose
test: The composite over Z->Z/6->Z/2 is the map over Z->Z/2. not: the composite is the plain function composite of h and g (their domains differ).
from: api:071-A01 leaf:071-r01 ; Mathlib, the declaration under formal

### 071.projection
kind: functor
statement: (R,M)|->R; an opfibration with fibre Mod_R.
as-functor: ->Rings; equal to 026.projection under the comparison.
why: none
origin: derived 071.morphism
compute: total.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.ModulesOverRingsExt.ring, CasCatalogue.Catalogue.FibrationRegistration.modulesExtRing_isCofibered (commutative rings only) ; new for associative rings
needs: 071.morphism
test: The fibre over Z is Ab. not: it is full.
from: ; standard theory

### 071.cocartesian-lift
kind: universal
statement: For q:R->S and M: (q,id):(R,M)->(S,q_!M). Every (pq,h) from (R,M) factors as (p,h')(q,id) for a unique h'.
as-functor: Cocleavage, natural in M; the pushforward is 025.extension-of-scalars.
why: none
origin: derived 025.extension-restriction-adjunction
compute: total.
engines: none
formal: mathlib ModuleCat.extendRestrictScalarsAdj
needs: 071.morphism 071.compose 025.extension-restriction-adjunction
test: (Z,Z^2)->(Q,Q^2). not: (Z,Z)->(Q,Q^2) by 1|->(1,0) is cocartesian.
from: api:026-A07 leaf:026-r07 api:071-A02 leaf:071-r02 ; Mathlib, the declaration under formal

### 071.comparison-with-cartesian
kind: cell
statement: f:M->q^*N corresponds to g=(s tensor x|->s f(x)); identities on objects. The correspondence respects composition and identities.
as-functor: Isomorphism of categories between 071 and 026 over Rings, the mate correspondence of q_! -| q^*.
why: none
origin: derived 025.extension-restriction-adjunction
compute: total both ways.
engines: none
formal: mathlib ModuleCat.ExtendRestrictScalarsAdj.homEquiv, ModuleCat.extendRestrictScalarsAdj (the correspondence of maps, commutative rings) ; new for the isomorphism of categories
needs: 071.cocartesian-lift 026.cartesian-lift 026.compose 025.extension-restriction-adjunction
test: For q:Z->Z/3, reduction Z/6->Z/3 corresponds to the identity of Z/3. not: f injective iff g injective.
from: api:071-A02 leaf:071-r02 ; standard theory

### 071.underlying-cell
kind: cell
statement: The functor (R,M)|->U(M), (q,g)|->(x|->g(1 tensor x)) equals 026.forget-to-sets after 071.comparison-with-cartesian.
as-functor: Invertible 2-cell with identity components.
why: none
origin: derived 071.comparison-with-cartesian
compute: total.
engines: none
formal: new from 071.comparison-with-cartesian
needs: 071.comparison-with-cartesian 026.forget-to-sets
test: Both send (Z->Q,id on Q) from (Z,Z) to n|->n. not: g itself is a function on U(M).
from: ; standard theory

### 071.regular-section
kind: functor
statement: R|->(R,R), q|->(q, S tensor_R R->S, s tensor r|->s q(r)), an isomorphism; so every arrow in the image is cocartesian.
as-functor: Rings->this category, cocartesian section; equal to 026.regular-section under the comparison.
why: none
origin: derived 026.regular-section 025.extension-composite-cell
compute: total.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.regularSection (commutative rings only) ; new for associative rings and for the arrows being cocartesian
needs: 026.regular-section 025.extension-composite-cell 071.cocartesian-lift
test: q:Z->Z/6: Z/6 tensor Z=Z/6. not: the section is cartesian (q^*S=R only for isomorphisms q).
from: api:071-A03 leaf:071-r03 ; standard theory

### 071.cocartesian-sections
kind: method
statement: A cocartesian section over a diagram D of rings is a compatible system (M_R, M_S=S tensor_R M_R). Over the localizations of one ring and their overlaps these are descent data (025.faithfully-flat-descent).
as-functor: Category of sections = 2-limit of the categories Mod_{D(j)}.
why: none
origin: native
compute: finite D of localizations at elements generating the unit ideal: gluing by a kernel.
engines: none
formal: mathlib CategoryTheory.Pseudofunctor.DescentData (the case of a covering family and its overlaps) ; new for cocartesian sections over a diagram of rings
needs: 071.cocartesian-lift 025.faithfully-flat-descent
test: Over Z, Z[1/2],Z[1/3],Z[1/6]: an abelian group is glued from its localizations. not: a system (M_2,M_3) without an isomorphism over Z[1/6] determines a Z-module.
from: ; Mathlib, the declaration under formal

### 071.invariants-of-extension
kind: comparison
statement: Under q_!: free of rank X, projective, flat, finitely generated, finitely presented are preserved; Fitting ideals extend; support is the preimage under Spec S->Spec R for finitely generated M (commutative case). Injective, torsion-free, faithful, simple, finite length are not preserved in general.
as-functor: The predicates are stable under cocartesian arrows, i.e. define sub-opfibrations.
why: Finitely generated for support as in 025.support: in general Supp(q_!M) lies in the preimage.
origin: derived 025.extension-of-scalars 030.fitting-base-change
compute: as the predicates.
engines: none
formal: mathlib Module.Free.tensor, Module.Projective.tensorProduct, Module.Flat.baseChange, Module.Finite.base_change ; new for Fitting ideals, the support formula and the negative statements
needs: 025.extension-of-scalars 030.fitting-base-change 025.support
test: S tensor R^2=S^2. not: S tensor M is torsion-free if M is (M=(x,y) in K[x,y], S=K[x,y]/(x)).
from: ; Mathlib, the declaration under formal

