# simple-modules-r: Simple modules
objects: R-modules S≠0 whose only submodules are 0 and S.
morphisms: all R-linear maps between them; each is 0 or an isomorphism.
kind: existence
paired-with: 085-cyclic-modules (a chosen generator; every nonzero element is one)
equality: as in Mod_R; Hom(S,T)≠0 already implies S isomorphic to T
forgets-to: simple-modules-r.inclusion to Mod_R
parallel-routes: none beyond those of 025

### simple-modules-r.from-maximal-left-ideal
kind: constructor
statement: R/m for m a maximal left ideal. Every simple S is R/Ann(x) for any x≠0 in S; R/m=R/m' iff m'=(m:a) for some a not in m.
as-functor: Surjection from maximal left ideals to isomorphism classes of simple modules; bijective for commutative R.
why: Commutativity for bijectivity (truth): over M_2(K) all maximal left ideals give K^2.
origin: derived 025.simple 025.point-annihilator
compute: maximality of m must be proved or decided by the ring.
engines: none
formal: mathlib isSimpleModule_iff_quot_maximal, IsSimpleModule.toSpanSingleton_surjective, IsSimpleModule.ker_toSpanSingleton_isMaximal ; new for the criterion R/m ≅ R/m'
needs: 025.simple 025.point-annihilator
test: Z/p for p prime. not: Z/4.
from: ; Mathlib, the declaration under formal

### simple-modules-r.inclusion
kind: functor
statement: S|->S, full and faithful; closed under isomorphism only: not under sums, submodules 0, quotients 0.
as-functor: Simple modules->Mod_R, landing in semisimple-modules-r.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.SimpleModuleCat
needs: 025.simple 025.identity
test: Z/2|->Z/2. not: it creates products.
from: ; standard theory

### simple-modules-r.division-ring
kind: functor
statement: S|->End_R(S), a division ring; S is a left vector space over it.
as-functor: Core->division rings (030.end); Hom(S,T) is 0 or a one-dimensional space on either side.
why: none
origin: derived 025.schur-lemma 030.endomorphism-field
compute: finite-dimensional over a computable field.
engines: Hecke: endomorphism_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/Morphisms.jl)
formal: mathlib Module.End.instDivisionRing
needs: 025.schur-lemma 030.endomorphism-field
test: End_Z(Z/p)=F_p. not: it is commutative always.
from: ; Mathlib, the declaration under formal

### simple-modules-r.isomorphism-decision
kind: decision
statement: Decide S=T: Hom(S,T)≠0.
as-functor: Equality in the set of isomorphism classes.
why: none
origin: derived 025.schur-lemma 030.isomorphism-decision
compute: finite-dimensional over a finitely generated algebra over a computable field; over commutative R compare annihilators.
engines: GAP: MTX.IsEquivalent, MTX.Isomorphism (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: is_isomorphic (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl)
formal: mathlib LinearMap.bijective_or_eq_zero
needs: 025.schur-lemma 030.isomorphism-decision
test: Z/2 and Z/3 are not isomorphic. not: equal K-dimension implies isomorphic.
from: ; Mathlib, the declaration under formal

### simple-modules-r.primitive-ideal
kind: functor
statement: Ann(S) is a (left) primitive two-sided ideal, the largest two-sided ideal in m if S=R/m. J(R)=intersection of all Ann(S). For R finite-dimensional over a field, S|->Ann(S) is a bijection to maximal two-sided ideals.
as-functor: Isomorphism classes->two-sided ideals.
why: Finite-dimensional (truth): the Weyl algebra in characteristic 0 is simple with infinitely many simple modules, all of annihilator 0.
origin: derived 025.annihilator
compute: finite-dimensional algebras.
engines: none
formal: mathlib Module.annihilator
needs: 025.annihilator simple-modules-r.from-maximal-left-ideal
test: Ann(Z/p)=(p). not: Ann(S) is a maximal left ideal.
from: ; Mathlib, the declaration under formal

### simple-modules-r.all-simple-modules
kind: method
statement: The set of isomorphism classes of simple modules, for R finite-dimensional over a field the finite set of simple summands of R/J(R).
as-functor: Rings->Sets contravariant for surjective ring maps (by restriction).
why: Finite-dimensional or left artinian for finiteness (truth): Z has infinitely many.
origin: native
compute: finite-dimensional algebra over a computable field: composition factors of R.
engines: Hecke: composition_factors of regular_module (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; Magma: IrreducibleModules
formal: new from simple-modules-r.from-maximal-left-ideal and 025.radical
needs: simple-modules-r.from-maximal-left-ideal 025.radical 025.composition-series
test: For Z/12: Z/2 and Z/3. not: the number equals the number of minimal left ideals (M_2(K): one class, one minimal left ideal for each line in K^2).
from: ; standard theory

### simple-modules-r.extension-of-field
kind: method
statement: For R a K-algebra, S simple finite-dimensional, K'/K a field extension: K' tensor_K S has finite length and is semisimple if K'/K is separable; S is absolutely simple iff End_R(S)=K iff all K' tensor S are simple.
as-functor: S|->K' tensor S from modules over R to modules over K' tensor R.
why: Separable (truth): R=K'=K(a^{1/p}), S=K': K' tensor_K K' is not reduced.
origin: derived 025.extension-of-scalars 030.endomorphism-field
compute: as 030.endomorphism-field.
engines: GAP: MTX.IsAbsolutelyIrreducible (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: is_absolutely_irreducible (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl)
formal: mathlib IsSimpleModule.algebraMap_end_bijective_of_isAlgClosed (End_R(S) = K for K algebraically closed) ; new for base change, separability and absolutely simple modules
needs: 025.extension-of-scalars 030.endomorphism-field
test: For K the reals, K[x]/(x^2+1) becomes a sum of two simples over C. not: simplicity is preserved by every extension.
from: ; standard theory

