# torsion-modules-r: Torsion modules
objects: modules M over a commutative ring R such that every x in M is killed by a regular element of R: tors(M)=M. No finite generation.
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: none
equality: as in Mod_R
forgets-to: torsion-modules-r.inclusion to Mod_R
parallel-routes: none beyond those of 025

### torsion-modules-r.torsion-module
kind: constructor
statement: From M and for each x a regular r with rx=0. Equivalently Q(R) tensor M=0, Q(R) the total ring of fractions.
as-functor: Predicate on Mod_R.
why: Commutative R as in 025.torsion.
origin: native
compute: finitely generated over a commutative domain with ELA: Ann(M)≠0, or rank 0.
engines: none
formal: mathlib Module.IsTorsion ; new for the criterion Q(R) ⊗ M = 0
needs: 025.torsion
test: Q/Z, sum_p Z/p. not: prod_p Z/p.
from: ; Mathlib, the declaration under formal

### torsion-modules-r.inclusion
kind: functor
statement: M|->M, full, faithful, exact; closed under submodules, quotients, extensions, direct sums and all colimits; right adjoint M|->tors(M).
as-functor: Hereditary torsion class; the kernel of Q(R) tensor -.
why: none
origin: derived 025.torsion
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.TorsionModuleCat
needs: torsion-modules-r.torsion-module 025.localization
test: Hom(T,M)=Hom(T,tors M). not: closed under infinite products.
from: ; standard theory

### torsion-modules-r.product
kind: universal
statement: The product here is tors(prod M_i); limits are torsion parts of limits; colimits as in Mod_R.
as-functor: Coreflective subcategory; a Grothendieck category.
why: none
origin: derived torsion-modules-r.inclusion 025.limit
compute: finite products as in Mod_R.
engines: none
formal: new from torsion-modules-r.inclusion
needs: torsion-modules-r.inclusion 025.limit
test: The product of all Z/p here is sum_p Z/p. not: it agrees with the product of sets.
from: ; standard theory

### torsion-modules-r.torsion-pair
kind: theorem
statement: (torsion, torsion-free) is a torsion pair: Hom(T,F)=0 for T torsion, F torsion-free, and every M has the sequence 0->tors M->M->M/tors M->0, unique up to isomorphism.
as-functor: Functorial in M (025.torsion-free-quotient).
why: none
origin: derived 025.torsion-free-quotient
compute: as 025.torsion.
engines: none
formal: mathlib Submodule.QuotientTorsion.torsion_eq_bot
needs: 025.torsion-free-quotient 072.torsion-free-module torsion-modules-r.torsion-module
test: Hom_Z(Q/Z,Z)=0. not: Hom(F,T)=0 (Z->Z/2).
from: ; Mathlib, the declaration under formal

### torsion-modules-r.primary-decomposition
kind: comparison
statement: Over a Dedekind domain R, M=sum over nonzero primes p of Gamma_p(M), and the category is equivalent to prod_p of p-primary torsion modules, those over the completion R^_p.
as-functor: Equivalence M|->(Gamma_p(M))_p with inverse the direct sum.
why: Dedekind (truth): see 025.primary-component.
origin: derived 025.primary-component
compute: Ann(x) factored for each x.
engines: none
formal: mathlib Submodule.isInternal_prime_power_torsion (finitely generated torsion modules only) ; new for all torsion modules and for the equivalence with the product of p-primary categories
needs: 025.primary-component 025.completion
test: Q/Z=sum_p Z[1/p]/Z. not: M is the product of its Gamma_p.
from: ; Mathlib, the declaration under formal

### torsion-modules-r.tensor-and-hom
kind: theorem
statement: M tensor N is torsion if M is; Tor_n(M,N) is torsion for R a domain and n>=1, all M,N; Hom(M,N) and Ext are torsion if M is finitely generated torsion.
as-functor: Ideal of the monoidal category Mod_R.
why: Finitely generated (truth): Hom(Q/Z,Q/Z)=Z^ is torsion-free.
origin: derived 025.tensor 025.tor
compute: total.
engines: none
formal: mathlib Module.IsTorsion ; lean-categories LeanCategories/Homological/TorTorsionClass.lean (isAddTorsion_tensorProduct_left, isAddTorsion_Tor_left: torsion of the additive group) ; new for general R, for Tor of all M over a domain, Hom and Ext
needs: 025.tensor 025.tor 025.hom-module torsion-modules-r.torsion-module
test: Tor_1(Q/Z,Q/Z)=Q/Z. not: Hom(M,N) is torsion for M torsion.
from: ; Mathlib, the declaration under formal

