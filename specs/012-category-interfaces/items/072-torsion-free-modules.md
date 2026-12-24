# 072-torsion-free-modules: Torsion-free modules
objects: modules M over a commutative ring R such that every regular element of R (non zero divisor) acts injectively on M. For a domain: rx=0 implies r=0 or x=0. No finite generation.
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: none; a basis of a free torsion-free module is data of 054
equality: as in Mod_R (025.equality-notions)
forgets-to: 072.inclusion to Mod_R
parallel-routes: none beyond those of 025, inherited through 072.inclusion; `cell 025.forget-cell` restricted to this subcategory

### 072.torsion-free-module
kind: constructor
statement: From M and a proof that rx=0, r regular, implies x=0.
as-functor: Predicate on Mod_R closed under submodules, products, direct sums, extensions and filtered colimits, hence under localization S^{-1}M as an R-module, and as an S^{-1}R-module if R is a domain; it contains all flat modules.
why: Domain for S^{-1}M over S^{-1}R (truth): in R=K[x,y,z]_(x,y,z)/(x^2,xy,xz) every regular element is a unit, so R/(x,y) is torsion-free, but at the prime (x,y) the ring is a discrete valuation ring with uniformizer y and R/(x,y) becomes its residue field. Commutative R: torsion is not a submodule in general otherwise (025.torsion).
origin: native
compute: finitely generated over a PID or commutative ELA domain: tors(M)=0.
engines: none
formal: mathlib Module.IsTorsionFree
needs: 025.torsion 025.torsion-definitions
test: Q, Z^N, (x,y) in K[x,y]. not: Z/2 over Z; and Z/4 over Z/4 is torsion-free although 2·2=0, since 2 is not regular.
from: api:072-A01 leaf:072-r01 ; Mathlib, the declaration under formal

### 072.inclusion
kind: functor
statement: M|->M, full and faithful; preserves and creates limits and filtered colimits, and preserves kernels and direct sums, not cokernels.
as-functor: Torsion-free modules->Mod_R, right adjoint of 072.torsion-free-quotient.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.TorsionFreeModuleCat
needs: 072.torsion-free-module 025.identity
test: Z-2->Z is a map here and its cokernel in Mod_Z, Z/2, is not an object. not: the inclusion is exact.
from: api:072-A01 leaf:072-r01 ; standard theory

### 072.torsion-free-quotient
kind: universal
statement: M/tors(M), with M->M/tors(M); every map from M to a torsion-free N factors uniquely.
as-functor: Left adjoint of 072.inclusion; the unit is onto.
why: none
origin: derived 025.torsion-free-quotient
compute: as 025.torsion.
engines: none
formal: mathlib Submodule.QuotientTorsion.torsion_eq_bot
needs: 025.torsion-free-quotient 072.inclusion
test: (Z+Z/2)|->Z. not: it preserves kernels (Z->Z/2 has kernel 2Z, and its image Z->0 has kernel Z).
from: api:072-A02 leaf:072-r02 ; Mathlib, the declaration under formal

### 072.cokernel
kind: universal
statement: The cokernel of f:M->N in this category is N/sat(im f). f is epi here iff N/im f is torsion. Every mono is injective.
as-functor: Reflection of 025.cokernel.
why: none
origin: derived 072.torsion-free-quotient 025.cokernel
compute: saturation of im f.
engines: none
formal: new from 072.torsion-free-quotient
needs: 072.torsion-free-quotient 025.cokernel 028.saturation
test: coker(2:Z->Z)=0, so 2 is mono and epi and not an isomorphism. not: the category is abelian.
from: ; standard theory

### 072.colimits
kind: universal
statement: All small colimits exist: the torsion-free quotient of the colimit in Mod_R. Limits, direct sums and filtered colimits agree with Mod_R.
as-functor: Reflective subcategory.
why: none
origin: derived 072.torsion-free-quotient 025.colimit
compute: as the parts.
engines: none
formal: new from 072.torsion-free-quotient and 025.colimit
needs: 072.torsion-free-quotient 025.colimit
test: The pushout of Z<-2-Z-2->Z is Z here (Z+Z/2 in Mod_Z). not: pushouts agree with those of Mod_Z.
from: ; standard theory

### 072.tensor
kind: functor
statement: M*N=(M tensor N)/tors, with unit R; symmetric monoidal, and the torsion-free quotient is strong monoidal. Hom_R(M,N) is torsion-free for torsion-free N and any M.
as-functor: Closed symmetric monoidal structure on this category.
why: Division by torsion is needed (truth): for I=(x,y) in K[x,y], x tensor y-y tensor x is a nonzero torsion element of I tensor I.
origin: derived 072.torsion-free-quotient 025.tensor-monoidal
compute: as 025.tensor-presentation and 025.torsion.
engines: none
formal: new from 072.torsion-free-quotient
needs: 072.torsion-free-quotient 025.tensor-monoidal
test: I*I=I^2 for I=(x,y). not: M tensor N is torsion-free for torsion-free M,N.
from: ; standard theory

### 072.embedding-in-fractions
kind: comparison
statement: M is torsion-free iff M->Q(R) tensor M is injective, Q(R) the total ring of fractions. For a domain with fraction field K, the rank of M is dim_K(K tensor M), and M is a submodule of K^(X).
as-functor: Unit of the adjunction for R->Q(R), restricted to this category.
why: A domain for the second sentence (truth): over Z x Z the ring Q x Q is not a field and dimension is a pair.
origin: derived 025.localization 025.torsion-definitions
compute: injectivity by construction.
engines: none
formal: mathlib IsLocalizedModule.injective_iff_isRegular (at the regular elements), IsLocalizedModule.isTorsionFree ; new for the embedding in K^(X)
needs: 025.localization 025.torsion-definitions 022.total-fractions 030.rank
test: Z^2 in Q^2. not: M is a lattice in K tensor M (Q itself is torsion-free and not finitely generated).
from: ; Mathlib, the declaration under formal

### 072.torsionless-embedding
kind: theorem
statement: A finitely generated torsion-free module over a domain R embeds in R^n with n=rank M, with torsion cokernel; it is torsionless.
as-functor: Existence of an embedding; the embedding is a choice.
why: Finite generation (truth): Q over Z has Hom(Q,Z)=0.
origin: derived 072.embedding-in-fractions 025.reflexive
compute: clear denominators in K tensor M.
engines: Oscar: double_dual (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Methods.jl)
formal: new from 072.embedding-in-fractions and 058.finitely-generated
needs: 072.embedding-in-fractions 025.reflexive 058.finitely-generated
test: (x,y) embeds in K[x,y]. not: Q embeds in Z^n.
from: ; standard theory

### 072.pure-subobjects
kind: comparison
statement: For M torsion-free, surjective (= regular epi) quotients M->N of M in this category correspond to saturated submodules S=sat(S), and for a domain to K-subspaces of K tensor M by S|->K S, V|->V∩M.
as-functor: Isomorphism of lattices {saturated submodules of M}=Sub_K(K tensor M), meets being intersections and joins sat(S+T).
why: Domain (truth), so that K tensor M is a vector space.
origin: derived 028.is-saturated 025.localization-subobjects
compute: intersection with a K-subspace over a PID.
engines: none
formal: mathlib Submodule.localized'gi (Galois insertion S↦K·S, V↦V∩M) ; new for the identification of its closed elements with quotients in this category
needs: 028.is-saturated 025.localization-subobjects 072.embedding-in-fractions
test: Saturated subgroups of Z^2 of rank 1 are the rational lines. not: S+T is saturated when S and T are.
from: ; Mathlib, the declaration under formal

### 072.flat-versus-torsion-free
kind: comparison
statement: Flat implies torsion-free for commutative R. The converse holds for all M iff, for R a domain, R is a Prufer domain (every finitely generated ideal invertible); for a PID or Dedekind domain torsion-free=flat, and finitely generated torsion-free=projective.
as-functor: Inclusion of full subcategories flat-modules-r in this one.
why: Prufer (truth): (x,y) in K[x,y] is torsion-free and not flat.
origin: native
compute: as the predicates.
engines: none
formal: mathlib Module.Flat.isTorsionFree, Module.Flat.flat_iff_torsion_eq_bot_of_isBezout, IsDedekindDomain.flat_iff_torsion_eq_bot ; new for Prüfer domains and projectivity of the finitely generated ones
needs: 072.torsion-free-module 025.is-flat 025.is-projective
test: Q over Z is flat. not: torsion-free implies free over Z for all modules (Q).
from: ; Mathlib, the declaration under formal

### 072.divisible
kind: comparison
statement: M torsion-free over a domain R is divisible (rM=M for r≠0) iff it is a K-vector space, iff M->K tensor M is an isomorphism. K tensor M is the injective hull of M.
as-functor: Mod_K->torsion-free modules, full embedding with left adjoint K tensor -.
why: Torsion-free (truth): Q/Z is divisible and not a Q-vector space.
origin: derived 072.embedding-in-fractions 025.rational-structure-unique
compute: divisibility by the generators of R suffices when there are finitely many prime elements to test, otherwise it is a proof input.
engines: none
formal: new ; mathlib IsLocalizedModule states that M→M' is the localization ; the equivalence of the three conditions and the injective hull are not stated
needs: 072.embedding-in-fractions 025.rational-structure-unique 025.injective-hull
test: The injective hull of Z is Q. not: Z[1/2] is divisible over Z.
from: ; Mathlib, the declaration under formal

