# injective-modules-r: Injective modules
objects: R-modules E such that maps into E extend along every monomorphism.
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: none; extensions of maps are choices
equality: as in Mod_R
forgets-to: injective-modules-r.inclusion to Mod_R
parallel-routes: none beyond those of 025

### injective-modules-r.injective-module
kind: constructor
statement: From E and any one of: extension property for monos; extension for left ideals I in R (Baer); every mono from E splits.
as-functor: Predicate 025.is-injective-module.
why: none
origin: native
compute: for R left noetherian and E given with solvable systems: finitely generated ideals suffice, one at a time; not a finite test in general.
engines: QPA: IsInjectiveModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Magma: IsInjective (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html)
formal: mathlib Module.Injective, Module.Baer.iff_injective
needs: 025.is-injective-module
test: Q over Z. not: Z/2 over Z.
from: ; Mathlib, the declaration under formal

### injective-modules-r.inclusion
kind: functor
statement: E|->E, full and faithful, closed under products, direct summands, extensions.
as-functor: Injective modules->Mod_R.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.InjectiveModuleCat
needs: injective-modules-r.injective-module 025.product
test: Q^N is injective over Z. not: quotients of injectives are injective for every R (R=K[x,y]).
from: ; standard theory

### injective-modules-r.bass
kind: theorem
statement: Direct sums (equivalently filtered colimits) of injective modules are injective iff R is left noetherian. Then every injective is a direct sum of indecomposable ones, unique up to order; for commutative noetherian R these are the E(R/p), p prime.
as-functor: Matlis: isomorphism classes of indecomposable injectives = Spec R for commutative noetherian R.
why: Noetherian (truth): for R=K^N and E_n=K e_n, each E_n is injective and the sum is not, since inclusion of sum E_n in R does not split.
origin: native
compute: Bass numbers mu_i(p,M)=dim Ext^i_{R_p}(k(p),M_p).
engines: none
formal: new (from lean-categories LeanCategories.Algebra.IsInjectiveHull and noetherian-modules-r.noetherian-module)
needs: 025.injective-hull 025.direct-sum injective-modules-r.injective-module noetherian-modules-r.noetherian-module
test: (Q/Z)=sum_p E(Z/p). not: decomposition into indecomposables exists over all rings.
from: ; standard theory

### injective-modules-r.enough-injectives
kind: theorem
statement: Every module embeds in an injective one: M->prod over Hom_R(M,E_0) of E_0, with E_0=Hom_Z(R,Q/Z), functorial in M.
as-functor: The functor M|->E_0^{Hom(M,E_0)} with a natural mono from the identity (a map M->N acts by reindexing along Hom(N,E_0)->Hom(M,E_0)).
why: none
origin: derived 025.character-module 025.coextension-of-scalars
compute: not finite data unless R is finite.
engines: none
formal: mathlib ModuleCat.enoughInjectives; new the functorial embedding
needs: 025.character-module 025.coextension-of-scalars injective-modules-r.injective-module
test: Z/2->Q/Z. not: injective hulls are functorial.
from: ; Mathlib, the declaration under formal

### injective-modules-r.choose-extension
kind: method
statement: For i:M->N mono and f:M->E a chosen g:N->E with g i=f. All g form a torsor under Hom(N/M,E).
as-functor: Fibre of the surjection Hom(N,E)->Hom(M,E).
why: Existence for infinitely generated N/M uses Zorn's lemma.
origin: derived 027.colift
compute: finite-dimensional algebras; divisible groups E=Q/Z^k, N/M finitely generated.
engines: CAP: InjectiveColift (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib Module.Injective.out (existence), CategoryTheory.Injective.factorThru (a chosen extension, in ModuleCat); new the torsor of all extensions
needs: 027.colift injective-modules-r.injective-module
test: 2Z->Q, 2|->1 extends by 1|->1/2. not: the extension is unique (into Q/Z).
from: ; Mathlib, the declaration under formal

### injective-modules-r.divisible
kind: comparison
statement: Injective implies divisible (rE=E for regular r in commutative R). Over a PID or Dedekind domain, divisible iff injective, and quotients of injectives are injective. Over Z: E=Q^(X)+sum_p Z[1/p]/Z^(X_p).
as-functor: Inclusion of full subcategories; equality iff the domain is Dedekind.
why: Dedekind (truth): K(x,y)/K[x,y] is divisible and not injective.
origin: native
compute: divisibility of a presented abelian group: finitely generated divisible is 0.
engines: none
formal: mathlib AddCommGrpCat.injective_of_isDivisibleBy
needs: injective-modules-r.injective-module 025.torsion
test: Q/Z. not: Z[1/2] is injective over Z.
from: ; Mathlib, the declaration under formal

### injective-modules-r.self-injective-rings
kind: theorem
statement: R is quasi-Frobenius iff projective modules = injective modules iff R is left noetherian and left self-injective. Then duality M|->M^* is exact and an equivalence on finitely generated modules. Examples: group algebras of finite groups over fields, Z/n, K[x]/(f).
as-functor: Equality of the two full subcategories.
why: Conditions (truth): Z is not self-injective; K^N is self-injective and not noetherian.
origin: native
compute: finite-dimensional algebra: compare R with the dual of R_R.
engines: QPA: IsSelfinjectiveAlgebra
formal: lean-categories LeanCategories/Homological/FrobeniusAlgebra.lean (Frobenius algebras over a field are quasi-Frobenius); new the characterization by noetherian and self-injective and the duality
needs: injective-modules-r.injective-module projective-modules-r.projective-module 025.dual
test: Z/4 over itself is injective. not: K[x,y]/(x,y)^2 is self-injective.
from: ; standard theory

### injective-modules-r.matlis-duality
kind: theorem
statement: R commutative noetherian local, complete, residue field k, E=E(k): D=Hom_R(-,E) is an exact contravariant equivalence between noetherian and artinian modules, M=DDM, D(k)=k, D(R)=E, length(DM)=length(M).
as-functor: D:noetherian-modules-r^op->artinian-modules-r.
why: Complete (truth): without it D D R is the completion of R. Noetherian: definition of the two sides.
origin: derived 025.injective-hull 025.double-dual
compute: finite length M: as the K-dual if K is contained in R with residue field K.
engines: none
formal: new from 025.injective-hull
needs: 025.injective-hull 025.double-dual noetherian-modules-r.noetherian-module artinian-modules-r.artinian-module
test: R=Z_p, E=Q_p/Z_p: D(Z/p^n)=Z/p^n. not: DD M=M for all M.
from: ; standard theory

### injective-modules-r.injective-resolution
kind: method
statement: 0->M->E^0->E^1->... exact, E^i injective; minimal if E^i is the hull of the i-th cosyzygy; unique up to homotopy, minimal ones up to isomorphism.
as-functor: Mod_R->homotopy category of complexes.
why: none
origin: derived injective-modules-r.enough-injectives 025.injective-hull
compute: finite-dimensional algebras, degree by degree.
engines: QPA: InjectiveResolution
formal: mathlib CategoryTheory.InjectiveResolution, CategoryTheory.InjectiveResolution.homotopyEquiv, CategoryTheory.injectiveResolutions; lean-categories LeanCategories.Algebra.IsMinimalInjectiveResolution (the minimality predicate)
needs: injective-modules-r.enough-injectives 025.injective-hull 025.cokernel
test: 0->Z->Q->Q/Z->0. not: every module has a finite one.
from: ; Mathlib, the declaration under formal

