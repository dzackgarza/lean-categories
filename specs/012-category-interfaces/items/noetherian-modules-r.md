# noetherian-modules-r: Noetherian modules
objects: modules in which every submodule is finitely generated (025.noetherian).
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: none; generators of a given submodule are data (051)
equality: as in Mod_R
forgets-to: noetherian-modules-r.inclusion to Mod_R; to finitely generated modules (058)
parallel-routes: noetherian -> finitely generated -> Mod_R and noetherian -> Mod_R: `cell noetherian-modules-r.inclusion`, identity components

### noetherian-modules-r.noetherian-module
kind: constructor
statement: From M and a proof of the ascending chain condition; or from R left noetherian and M finitely generated; or from a filtration with noetherian quotients.
as-functor: Predicate 025.noetherian.
why: Finitely generated M over noetherian R (truth): sum_N R is not noetherian for R≠0.
origin: native
compute: by theorems on R: fields, PIDs, finite rings, R[x], quotients and localizations of these.
engines: none
formal: mathlib isNoetherian_iff (ascending chain condition), isNoetherian_of_isNoetherianRing_of_finite, isNoetherian_of_range_eq_ker (extensions, hence finite filtrations)
needs: 025.noetherian 058.finitely-generated
test: Z^n; Z/n. not: Q over Z.
from: ; Mathlib, the declaration under formal

### noetherian-modules-r.inclusion
kind: functor
statement: M|->M, full, faithful, exact; closed under submodules, quotients, extensions, finite sums (a Serre subcategory).
as-functor: Noetherian modules->Mod_R; it is an abelian category with finite limits and colimits computed in Mod_R.
why: Finite sums only (truth): sum_N K is not noetherian.
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.NoetherianModuleCat
needs: noetherian-modules-r.noetherian-module 025.is-abelian-category
test: The kernel of Z^3->Z^2 is an object. not: infinite products exist (Z^N).
from: ; standard theory

### noetherian-modules-r.hilbert-basis
kind: theorem
statement: If R is left noetherian so are R[x], R/I and T^{-1}R for central T; hence finitely generated modules over finitely generated commutative algebras over a noetherian ring are noetherian.
as-functor: Stability of the class of rings.
why: Finitely generated algebra (truth): K[x_1,x_2,..].
origin: native
compute: for ELA fields and Z, Groebner bases give the generators of submodules.
engines: none
formal: mathlib Polynomial.isNoetherianRing, Ideal.Quotient.isNoetherianRing, IsLocalization.isNoetherianRing, Algebra.FiniteType.isNoetherianRing (all for commutative R) ; new for noncommutative left noetherian R
needs: noetherian-modules-r.noetherian-module 022.polynomial-ring
test: Submodules of Z[x,y]^n are finitely generated. not: subrings of noetherian rings are noetherian (K[x_1,x_2,..] in its fraction field).
from: ; Mathlib, the declaration under formal

### noetherian-modules-r.noetherian-induction
kind: method
statement: For a property of submodules (or quotients) of M: if it holds for S whenever it holds for all larger submodules, it holds for all. Consequence: a finitely generated module over commutative noetherian R has a finite filtration with factors R/p, p prime.
as-functor: The filtration is a choice; the primes include Ass(M) and lie in Supp(M).
why: Noetherian (truth): well-foundedness of > on Sub(M).
origin: native
compute: the filtration by repeatedly choosing an associated prime.
engines: none
formal: mathlib IsNoetherian.induction, IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime
needs: 025.noetherian 025.associated-primes
test: Z/4: 0<2Z/4<Z/4 with factors Z/2. not: the primes occurring are independent of the filtration (0<2Z<Z has (0),(2)).
from: ; Mathlib, the declaration under formal

### noetherian-modules-r.endomorphisms
kind: theorem
statement: A surjective endomorphism of a noetherian module is injective. Every noetherian module is a finite direct sum of indecomposable modules, not uniquely in general. No infinite independent family of nonzero submodules exists.
as-functor: Consequences for 030.end.
why: Noetherian (truth): the left shift on K^(N).
origin: native
compute: total.
engines: none
formal: mathlib IsNoetherian.injective_of_surjective_endomorphism, WellFoundedGT.finite_ne_bot_of_iSupIndep (no infinite independent family) ; new for the decomposition into indecomposable modules
needs: 025.noetherian 025.is-surjective 025.indecomposable
test: On Z^n: onto implies iso. not: injective implies onto (2 on Z).
from: ; Mathlib, the declaration under formal

### noetherian-modules-r.stationary-value
kind: method
statement: For an ascending chain (S_n) of submodules, the union S and the least n with S_n=S. The union always exists; n exists because M is noetherian.
as-functor: Functor from ascending chains to Sub(M).
why: Noetherian for existence of n (truth). Computability: the first n with S_n=S_{n+1} need not be the stationary index unless the chain has a rule such as S_{n+1}=(S_n:x).
origin: native
compute: chains given by a recursion S_{n+1}=F(S_n): stop at the first repetition.
engines: none
formal: mathlib monotonicSequenceLimitIndex, WellFoundedGT.iSup_eq_monotonicSequenceLimit, monotone_stabilizes_iff_noetherian
needs: 025.noetherian 028.sum 028.equality
test: (12Z:2^n): 12Z,6Z,3Z,3Z: n=2. not: n is bounded by the number of generators of M.
from: ; Mathlib, the declaration under formal

