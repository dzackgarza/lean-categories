# semisimple-modules-r: Semisimple modules
objects: modules that are sums of simple submodules, of any length; 0 included.
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: none; a decomposition into simple summands is a choice, the isotypic decomposition is not (084-group-modules)
equality: isomorphism is equality of multiplicities, as cardinals
forgets-to: semisimple-modules-r.inclusion to Mod_R
parallel-routes: none beyond those of 025

### semisimple-modules-r.from-simples
kind: constructor
statement: sum_i S_i for any family of simple modules; every object has this form.
as-functor: the completion of the additive category of finite sums of simple modules under arbitrary direct sums: Hom(sum_i S_i,sum_j T_j)=prod_i sum_j Hom(S_i,T_j), since each S_i is finitely generated. (Not the free coproduct completion, where a map would send S_i to a single T_j.)
why: none
origin: derived 025.direct-sum 025.simple
compute: total.
engines: none
formal: mathlib isSemisimpleModule_iff_exists_linearEquiv_dfinsupp, IsSemisimpleModule.sSup_simples_eq_top
needs: 025.direct-sum 025.simple 025.semisimple
test: Z/2+Z/2+Z/3. not: Z/4.
from: ; Mathlib, the declaration under formal

### semisimple-modules-r.inclusion
kind: functor
statement: M|->M; full, faithful, exact, closed under submodules, quotients, direct sums; right adjoint 025.socle.
as-functor: Semisimple modules->Mod_R.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.SemisimpleModuleCat
needs: 025.semisimple 025.socle
test: Submodules of Z/6 are semisimple. not: extensions of semisimple modules are semisimple (Z/4).
from: ; standard theory

### semisimple-modules-r.all-sequences-split
kind: theorem
statement: M is semisimple iff every submodule is a summand. In this subcategory every object is projective and injective relative to it.
as-functor: A spectral category: abelian with all sequences split.
why: none
origin: native
compute: a complement: a maximal set of simple summands independent of N; for infinite sums this uses Zorn's lemma.
engines: none
formal: mathlib isSemisimpleModule_iff, IsSemisimpleModule.extension_property, IsSemisimpleModule.lifting_property
needs: 025.semisimple 025.split-sequence
test: In K^2 every line has a complement. not: the complement is unique.
from: ; Mathlib, the declaration under formal

### semisimple-modules-r.multiplicity
kind: functor
statement: [M:S]=dim of Hom_R(S,M) as a right vector space over End(S); equivalently the cardinal of summands isomorphic to S in any decomposition. M=N iff [M:S]=[N:S] for all simple S.
as-functor: Core->discrete functions from simple classes to cardinals; a complete invariant.
why: none
origin: derived 025.schur-lemma simple-modules-r.division-ring
compute: finite length: 025.composition-series.
engines: Hecke: composition_factors_with_multiplicity (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; GAP: MTX.CollectedFactors (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Magma: ConstituentsWithMultiplicities (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib isotypicComponent
needs: 025.schur-lemma simple-modules-r.division-ring semisimple-modules-r.from-simples
test: [Z/2+Z/2+Z/3 : Z/2]=2. not: [M:S]=dim_K Hom(S,M) for a K-algebra when End(S)≠K.
from: ; Mathlib, the declaration under formal

### semisimple-modules-r.endomorphism-ring
kind: theorem
statement: For M=sum S_i^(X_i) with S_i pairwise non-isomorphic simple, End(M)=prod_i End(S_i^(X_i)), column-finite matrix rings over End(S_i); for finite multiplicities n_i, prod M_{n_i}(D_i) with D_i=End(S_i).
as-functor: As 030.end restricted to this subcategory.
why: No finiteness for the first form; finite multiplicities give ordinary matrix rings (truth): for infinite X_i the matrices are column-finite.
origin: derived 025.schur-lemma 025.hom-direct-sum-product
compute: finite length.
engines: none
formal: mathlib IsSemisimpleModule.exists_end_algEquiv_pi_matrix_end
needs: 025.schur-lemma 025.hom-direct-sum-product 025.endomorphism-ring
test: End((Z/2)^2+Z/3)=M_2(F_2) x F_3. not: End(M) is commutative iff M is simple.
from: ; Mathlib, the declaration under formal

### semisimple-modules-r.semisimple-rings
kind: theorem
statement: _R R semisimple iff all left modules are semisimple iff all are projective iff all are injective iff R=prod_{i=1}^k M_{n_i}(D_i) with D_i division rings (Wedderburn-Artin); the number k is the number of simple modules. The condition is left-right symmetric.
as-functor: Then Mod_R=prod_i Mod_{D_i}.
why: none
origin: derived semisimple-modules-r.endomorphism-ring 025.right-modules
compute: finite-dimensional algebras over computable fields: J(R)=0, then central idempotents.
engines: none
formal: mathlib IsSemisimpleRing, IsSemisimpleRing.isSemisimpleModule, isSemisimpleRing_iff_pi_matrix_divisionRing, IsSemisimpleRing.instMulOpposite ; new for the projective and injective criteria
needs: semisimple-modules-r.endomorphism-ring 025.right-modules 025.product-ring 025.morita-equivalence
test: K[x]/(f), f squarefree. not: Z is semisimple since J(Z)=0.
from: ; Mathlib, the declaration under formal

### semisimple-modules-r.length
kind: comparison
statement: For semisimple M: length finite iff finitely generated iff noetherian iff artinian; length is the sum of multiplicities.
as-functor: Restriction of 025.length.
why: This entry says the usual finiteness conditions agree for semisimple modules; without semisimplicity they differ (truth): Z is finitely generated of infinite length.
origin: derived 025.length semisimple-modules-r.multiplicity
compute: total for given decompositions.
engines: none
formal: mathlib IsSemisimpleModule.finite_tfae ; new for length as sum of multiplicities
needs: 025.length semisimple-modules-r.multiplicity 025.noetherian 025.artinian
test: Z/2+Z/3 has length 2. not: sum_p Z/p is finitely generated.
from: ; Mathlib, the declaration under formal

