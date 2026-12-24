# artinian-modules-r: Artinian modules
objects: modules with the descending chain condition on submodules (025.artinian).
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: none
equality: as in Mod_R
forgets-to: artinian-modules-r.inclusion to Mod_R
parallel-routes: none beyond those of 025

### artinian-modules-r.artinian-module
kind: constructor
statement: From M and a proof of the descending chain condition; or a finitely generated module over a left artinian ring; or a module of finite length; or over commutative noetherian local R, any essential extension of a finite sum of copies of the residue field k, such as E(k).
as-functor: Predicate 025.artinian.
why: Finitely generated over a left artinian ring (truth): an infinite sum of simple modules is not artinian.
origin: native
compute: by theorems on R.
engines: none
formal: mathlib IsArtinian, isArtinian_of_fg_of_artinian (finitely generated over an artinian ring), isFiniteLength_iff_isNoetherian_isArtinian (finite length) ; new for essential extensions of k^n over a noetherian local ring
needs: 025.artinian
test: Z[1/p]/Z. not: Z, and Q/Z (infinite sum of p-parts).
from: ; Mathlib, the declaration under formal

### artinian-modules-r.inclusion
kind: functor
statement: M|->M, full, faithful, exact; closed under submodules, quotients, extensions, finite sums.
as-functor: Artinian modules->Mod_R, abelian subcategory.
why: Finite sums only (truth): sum_N K.
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.ArtinianModuleCat
needs: artinian-modules-r.artinian-module 025.is-abelian-category
test: Z/4+Z[1/2]/Z. not: closed under infinite sums.
from: ; standard theory

### artinian-modules-r.essential-socle
kind: theorem
statement: Artinian M: soc(M) is a finite sum of simples and essential in M; conversely M is artinian iff every quotient of M is finitely cogenerated (socle finitely generated and essential).
as-functor: Statement about 025.socle.
why: Finiteness of the socle is a consequence; for all quotients it is equivalent to the descending chain condition.
origin: native
compute: as 025.socle.
engines: none
formal: mathlib IsArtinian.set_has_minimal ; new for the socle
needs: 025.socle 025.essential-superfluous artinian-modules-r.artinian-module
test: soc(Z[1/p]/Z)=Z/p. not: a finitely generated essential socle implies artinian (R=K+V, V^2=0, dim V infinite, M=Hom_K(R,K)).
from: ; Mathlib, the declaration under formal

### artinian-modules-r.attached-primes
kind: method
statement: Let R be commutative noetherian and M artinian. Att(M)={p prime : p=Ann(M/N) for a submodule N}. It is finite, and empty iff M=0. M is a finite sum of submodules S_i on which every r in R acts surjectively or nilpotently, and Att(M) is the set of the ideals rad Ann(S_i) of an irredundant such sum. r:M→M is surjective iff r lies in no p in Att(M), and nilpotent iff r lies in every one. For 0→M'→M→M''→0: Att(M'')⊆Att(M)⊆Att(M')∪Att(M'').
as-functor: Core of artinian modules→finite subsets of Spec R; monotone for quotients.
why: artinian: for ℤ over ℤ the set {Ann(ℤ/N)} contains every prime (p), and it is infinite. Noetherian: rad Ann(S_i) is then the annihilator of a quotient of S_i.
origin: native
compute: R complete local: Att(M)=Ass(M^∨) by injective-modules-r.matlis-duality, with M^∨ finitely generated.
engines: none
formal: new from IsArtinian and Module.annihilator
needs: artinian-modules-r.artinian-module 025.associated-primes noetherian-rings.is-noetherian injective-modules-r.matlis-duality
test: over ℤ, Att(ℤ/4)={(2)} and Att(ℤ[1/p]/ℤ)={(0)}. not: Att(M)=Ass(M) (Ass(ℤ[1/p]/ℤ)={(p)}).
from: ; standard theory

### artinian-modules-r.endomorphisms
kind: theorem
statement: An injective endomorphism of an artinian module is bijective.
as-functor: Consequence for 030.end.
why: Artinian (truth): 2 on Z.
origin: native
compute: total.
engines: none
formal: mathlib IsArtinian.bijective_of_injective_endomorphism
needs: 025.artinian 025.is-injective
test: On Z/8, injective implies bijective. not: surjective implies injective (p on Z[1/p]/Z).
from: ; Mathlib, the declaration under formal

### artinian-modules-r.artinian-rings
kind: theorem
statement: R left artinian implies J(R) nilpotent, R/J(R) semisimple, R left noetherian, and for left modules: noetherian iff artinian iff finite length iff finitely generated. A commutative artinian ring is a finite product of local ones.
as-functor: The categories noetherian, artinian, finite length, finitely generated coincide over such R.
why: Artinian (truth): over Z the four classes are not equal: Z is noetherian and finitely generated but not artinian, Z[1/p]/Z is artinian but neither noetherian nor finitely generated.
origin: native
compute: finite-dimensional algebras and finite rings.
engines: none
formal: mathlib IsArtinianRing.equivPi
needs: 025.artinian 025.radical 025.semisimple finite-length-modules-r.finite-length-module
test: Z/12=Z/4 x Z/3. not: R left artinian implies right artinian (the matrices (x,y;0,z) with x,y real and z rational).
from: ; Mathlib, the declaration under formal

