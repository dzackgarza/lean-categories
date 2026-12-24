# flat-modules-r: Flat and faithfully flat modules
objects: left R-modules M with - tensor_R M exact, R arbitrary.
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: none
equality: as in Mod_R
forgets-to: flat-modules-r.inclusion to Mod_R
parallel-routes: projective -> flat -> Mod_R and projective -> Mod_R: `cell flat-modules-r.inclusion`, identity components

### flat-modules-r.flat-module
kind: constructor
statement: From M and any one of: exactness of - tensor M; injectivity of I tensor M->M for finitely generated right ideals I; the equational criterion; a filtered system of finitely generated free modules with colimit M.
as-functor: Predicate 025.is-flat.
why: M is arbitrary; finitely generated ideals suffice because every ideal is their directed union.
origin: native
compute: as 025.is-flat.
engines: Singular: isFlat (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; Oscar: is_flat (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl)
formal: mathlib Module.Flat.iff_lTensor_exact
needs: 025.is-flat
test: Z[1/2] over Z. not: Z/2 over Z.
from: ; Mathlib, the declaration under formal

### flat-modules-r.inclusion
kind: functor
statement: M|->M, full and faithful; closed under direct sums, summands, extensions, filtered colimits, pure submodules and, for commutative R, tensor products.
as-functor: Flat modules->Mod_R.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.FlatModuleCat (declared there for commutative rings only)
needs: flat-modules-r.flat-module 025.filtered-colimit
test: Q=colim of copies of Z. not: products of flat modules are flat for every R (they are for all products iff R is right coherent).
from: ; standard theory

### flat-modules-r.equational-criterion
kind: theorem
statement: M is flat iff for every relation sum_i r_i x_i=0 there are y_j in M, a_ij in R with x_i=sum_j a_ij y_j and sum_i r_i a_ij=0 for all j. Equivalently every map from a finitely presented module to M factors through a finitely generated free module.
as-functor: Lazard: flat modules = ind-completion of finitely generated free modules.
why: Relations are finite sums; finitely presented sources (truth): id_Q does not factor through a free Z-module.
origin: derived 025.pure-tensors
compute: a certificate for each relation; no finite test over all relations.
engines: none
formal: mathlib Module.Flat.iff_forall_isTrivialRelation
needs: 025.pure-tensors flat-modules-r.flat-module
test: 2·(1/2)-1·1=0 in Q: y=1/2, x=(1/2,1)=(1,2)y. not: 2·1=0 in Z/2 is trivial in this sense.
from: ; Mathlib, the declaration under formal

### flat-modules-r.tor-criterion
kind: theorem
statement: M flat iff Tor_1(-,M)=0 iff Tor_1(R/I,M)=0 for finitely generated right ideals I. In 0->M'->M->M''->0 with M'' flat: M' flat iff M flat, and A tensor of the sequence is exact for all A.
as-functor: Statement on 025.tor.
why: Finitely generated I suffice since Tor commutes with filtered colimits; in the test I finitely generated is needed (truth): for a valuation domain with maximal ideal m=m^2≠0, R/m is torsion, hence not flat. Tor_1(R/I,M)=0 iff I tensor M->M is injective.
origin: derived 025.tor-long-exact
compute: one ideal at a time.
engines: none
formal: mathlib Module.Flat.iff_rTensor_injective (R commutative: injectivity of I⊗M→M for finitely generated I) ; new for noncommutative R, the form with Tor_1 and the statement on short exact sequences
needs: 025.tor-long-exact flat-modules-r.flat-module
test: R/I flat, I finitely generated two-sided in commutative R, iff I=I^2. not: M,M' flat imply M/M' flat.
from: ; Mathlib, the declaration under formal

### flat-modules-r.flat-finitely-presented
kind: theorem
statement: Finitely presented flat modules are projective. Over a left noetherian ring, a commutative domain or a commutative local ring, finitely generated flat modules are projective.
as-functor: Equality of full subcategories inside finitely presented modules.
why: Finitely presented (truth): R=prod_N F_2, M=R/F_2^(N).
origin: derived flat-modules-r.equational-criterion
compute: as 025.is-projective.
engines: none
formal: mathlib Module.Flat.projective_of_finitePresentation, Module.free_of_flat_of_isLocalRing (R commutative) ; new for noncommutative R and for finitely generated flat modules over domains
needs: flat-modules-r.equational-criterion projective-modules-r.projective-module
test: Finitely generated flat over Z is free. not: Q over Z is projective.
from: ; Mathlib, the declaration under formal

### flat-modules-r.faithfully-flat
kind: decision
statement: M is faithfully flat if a sequence is exact iff its tensor with M is; iff flat and A tensor M=0 implies A=0; iff flat and mM≠M for every maximal right ideal m (left module M).
as-functor: Full subcategory of flat modules; closed under direct sums with flat modules, and base change.
why: none
origin: native
compute: finitely generated projective over commutative R: rank nowhere 0.
engines: none
formal: mathlib Module.FaithfullyFlat
needs: flat-modules-r.flat-module 025.tensor
test: R^(X), X nonempty. not: Q over Z.
from: ; Mathlib, the declaration under formal

### flat-modules-r.flat-dimension
kind: method
statement: fd(M) is the least length of a flat resolution; fd(M)<=n iff Tor_{n+1}(-,M)=0. Weak global dimension is left-right symmetric; <=1 for Prufer domains, 0 iff R is von Neumann regular.
as-functor: Core(Mod_R)->N union {infinity}, with -infinity for 0.
why: none
origin: derived 025.homological-dimensions
compute: finitely presented over noetherian R: equals pd.
engines: none
formal: lean-categories LeanCategories.Homological.flatDimension, LeanCategories.Homological.HasFlatDimensionLE ; new Tor criterion and symmetry of the weak dimension
needs: 025.homological-dimensions
test: fd(Q)=0, fd(Z/2)=1. not: fd=pd (Q over Z).
from: ; standard theory

### flat-modules-r.flat-locus
kind: method
statement: For R commutative and M finitely presented, {p: M_p flat over R_p}={p: M_p free over R_p} is open; its complement is V(sum_r Fitt_r(M)·Ann(Fitt_{r-1}(M))), Fitt_{-1}=0, since M_p is free of rank r iff Fitt_{r-1}(M)_p=0 and Fitt_r(M)_p=R_p.
as-functor: Core(f.g. modules)->open subsets of Spec R, compatible with flat base change.
why: Finitely presented (truth): let R be the ring of eventually constant sequences in K[e]/(e^2) with limit in K, I the ideal of eventually zero sequences with values in Ke, M=R/I finitely generated: M is flat at the point at infinity (I vanishes there) and at none of the points n, which accumulate there. For noetherian R finitely generated suffices.
origin: derived 030.rank-strata
compute: Fitting ideals and Ext^1 supports.
engines: Oscar: non_flat_locus (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl) ; Singular: flatLocus, flatteningStrat (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: mathlib Module.isOpen_freeLocus
needs: 030.rank-strata flat-modules-r.flat-finitely-presented
test: For Z+Z/2 it is Spec Z minus (2). not: the flat locus of a flat module can be proper.
from: ; Mathlib, the declaration under formal

### flat-modules-r.exact-tensor-on-pure
kind: theorem
statement: 0->M'->M->M''->0 is pure exact if it stays exact under A tensor - for all A. M'' is flat iff every exact sequence ending in M'' is pure exact.
as-functor: Characterizes flat modules by 025.pure-submodule.
why: none
origin: derived flat-modules-r.tor-criterion 025.pure-submodule
compute: M'' finitely presented: pure iff split.
engines: none
formal: new from 025.pure-submodule and flat-modules-r.tor-criterion
needs: flat-modules-r.tor-criterion 025.pure-submodule
test: 0->Z->Z[1/2]->Z[1/2]/Z->0 is not pure (tensor with Z/2). not: every sequence starting in a flat module is pure.
from: ; standard theory

### flat-modules-r.products-over-coherent-rings
kind: theorem
statement: R is left coherent iff every product of flat right R-modules is flat, iff every power (R_R)^I is flat (Chase).
as-functor: Statement on 025.product restricted to flat modules: the subcategory of flat right modules is closed under products in Mod-R exactly for these R.
why: Left coherent (truth): for R=k[x_1,x_2,…]/(x_i x_j) the power R^ℕ is not flat.
origin: native
compute: none: a statement about all products.
engines: none
formal: new from Module.Flat and Module.FinitePresentation
needs: 025.coherent 025.product flat-modules-r.flat-module
test: ℤ^ℕ is flat over ℤ and not free. not: products of flat modules are flat over every ring.
from: ; standard theory

### flat-modules-r.flat-cover
kind: method
statement: A flat cover of M is a map φ:F→M with F flat such that every map F'→M with F' flat factors through φ, and every endomorphism g of F with φg=φ is an automorphism. Every module over every ring has one (Bican, El Bashir, Enochs). φ is surjective, and Ext^1(F',ker φ)=0 for every flat F'. For two flat covers of M there is an isomorphism over M, not unique in general.
as-functor: Not a functor: an object is assigned up to non-unique isomorphism over M; maps M→N lift to F→G, not canonically.
why: existence uses the axiom of choice; it is infinite data in general.
origin: native
compute: R perfect: flat modules are projective and φ is the projective cover 025.projective-cover.
engines: none
formal: new from Module.Flat
needs: flat-modules-r.flat-module 025.ext 025.projective-cover
test: ℤ_p→ℤ/p is the flat cover of ℤ/p over ℤ, with ℤ_p the p-adic integers. not: ℤ→ℤ/p is one (the map ℤ_(p)→ℤ/p from the localization does not factor through ℤ).
from: ; standard theory
