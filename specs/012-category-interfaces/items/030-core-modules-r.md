# 030-core-modules-r: Modules up to isomorphism and their invariants
objects: all left R-modules.
morphisms: isomorphisms of R-modules, i.e. pairs (f,f^{-1}); this is the core groupoid of Mod_R. Constructions that are not functorial for all linear maps (rank, annihilator as ideal, End, Aut, length) are functors here.
kind: both-none
paired-with: none
equality: M and N are related by a set Iso(M,N), empty or a torsor under Aut(M). "Isomorphic" is the statement that it is nonempty (030.isomorphism-decision); a chosen isomorphism is data. Neither is equality of objects, and equality of invariants does not imply isomorphism.
forgets-to: 030.forget-to-modules, 030.forget-to-core-sets
parallel-routes: Core(Mod_R) -> Core(Sets) directly and through Core(Ab): `cell 030.forget-cell`. rank as cardinal of an independent set against dimension of K tensor M: `cell 030.rank-by-fractions` for domains.

### 030.isomorphism
kind: constructor
statement: From f:M->N, g:N->M with gf=1, fg=1 the arrow f; or from a bijective linear f, with g the inverse function.
as-functor: Arrows of Core(Mod_R).
why: none
origin: native
compute: given f between finitely presented modules over an ELA ring, g is computed by lifting identities.
engines: Magma: IsIsomorphic returning the map (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Hecke: is_isomorphic_with_isomorphism (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; QPA: IsomorphismOfModules (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib linearEquivIsoModuleIso
needs: 025.is-isomorphism
test: Z/6->Z/2+Z/3, 1|->(1,1). not: a bijection of underlying sets is an isomorphism.
from: api:030-A01 leaf:030-r01 ; Mathlib, the declaration under formal

### 030.forget-to-modules
kind: functor
statement: M|->M, f|->f.
as-functor: Core(Mod_R)->Mod_R, faithful, bijective on objects, full only onto isomorphisms.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Core.inclusion
needs: 030.isomorphism 025.linear-map
test: It reflects nothing new: every map in the image is invertible. not: it is full.
from: ; Mathlib, the declaration under formal

### 030.forget-to-core-sets
kind: functor
statement: M|->U(M), f|->the bijection U(f).
as-functor: Core(Mod_R)->Core(Sets)=002, the core of U.
why: none
origin: derived 025.forget-to-sets
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.core
needs: 025.forget-to-sets 030.isomorphism
test: card(U(Z/6))=6 is an invariant. not: it reflects isomorphy (Z/4, (Z/2)^2).
from: ; Mathlib, the declaration under formal

### 030.forget-cell
kind: cell
statement: The core of 025.forget-cell: Core(Mod_R)->Core(Ab)->Core(Sets) equals 030.forget-to-core-sets.
as-functor: Invertible 2-cell with identity components.
why: none
origin: derived 025.forget-cell
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.core
needs: 025.forget-cell 030.forget-to-core-sets
test: The bijection of an isomorphism is the same by both routes. not: the cell can be omitted when the two routes are implemented separately.
from: ; Mathlib, the declaration under formal

### 030.isomorphism-decision
kind: decision
statement: Given M,N decide whether Iso(M,N) is nonempty.
as-functor: The set of connected components of Core(Mod_R), as an equality test on it.
why: No algorithm is claimed for an arbitrary computable ring; the hypotheses under compute are those of the listed algorithms (computability).
origin: native
compute: R a PID with computable Smith form, M,N finitely presented; finite modules; finite-dimensional modules over a finitely generated algebra over a computable field, by Hom(M,N) and a generic or MeatAxe test; Dedekind domains by rank, Steinitz class and torsion.
engines: Hecke: is_isomorphic (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; Magma: IsIsomorphic (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; GAP: MTX.Isomorphism, MTX.IsEquivalent (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; QPA: IsomorphicModules (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; AbstractAlgebra: is_isomorphic over a PID (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/InvariantFactorDecomposition.jl)
formal: mathlib Module.nonempty_linearEquiv_iff_rank_eq (free modules) ; new for the other classes of modules
needs: 030.isomorphism
test: Z/6=Z/2+Z/3. not: Z/4=Z/2+Z/2.
from: api:030-A09 leaf:030-r09 ; Mathlib, the declaration under formal

### 030.choose-isomorphism
kind: method
statement: A chosen element of Iso(M,N) when nonempty; another choice differs by an element of Aut(M).
as-functor: No naturality: a function on pairs with a proof of nonemptiness.
why: none
origin: native
compute: as 030.isomorphism-decision, with output.
engines: Hecke: is_isomorphic_with_isomorphism (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; QPA: IsomorphismOfModules (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib LinearEquiv.ofRankEq (free modules) ; new for the other classes of modules
needs: 030.isomorphism-decision 030.aut
test: Z/5->Z/5 may be any of 1,2,3,4. not: finite-dimensional spaces V have isomorphisms V->V^* natural for all linear automorphisms of V.
from: ; Mathlib, the declaration under formal

### 030.aut
kind: functor
statement: Aut_R(M), the group of linear bijections M->M under composition; e:M->N acts by f|->e f e^{-1}.
as-functor: Core(Mod_R)->Groups.
why: none
origin: derived 030.isomorphism 025.compose
compute: elements: always. The group as finite data: M finite, or via units of a finite-dimensional End(M).
engines: GAP: AutomorphismGroup for finite abelian groups ; Magma: AutomorphismGroup for modules
formal: mathlib LinearEquiv.automorphismGroup
needs: 030.isomorphism 025.compose
test: Aut(Z)={1,-1}, Aut((Z/2)^2) has order 6. not: Aut is functorial on Mod_R.
from: api:025-A09 leaf:025-r09 api:030-A06 leaf:030-r06 ; Mathlib, the declaration under formal

### 030.end
kind: functor
statement: End_R(M) as ring, e:M->N acting by f|->e f e^{-1}. Its multiplicative monoid and additive group are 020.multiplicative-monoid and 020.additive-group of it.
as-functor: Core(Mod_R)->Rings.
why: none
origin: derived 025.endomorphism-ring
compute: as 025.endomorphism-ring.
engines: QPA: EndOverAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Magma: EndomorphismAlgebra (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Hecke: endomorphism_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/Morphisms.jl)
formal: mathlib LinearEquiv.conjRingEquiv
needs: 025.endomorphism-ring 030.isomorphism 020.multiplicative-monoid
test: End(Z/2+Z/4) has 2·2·2·4=32 elements. not: End(M)=End(N) implies M=N (Z and {a/b: b squarefree} in Q both have endomorphism ring Z).
from: api:030-A06 leaf:030-r06 ; Mathlib, the declaration under formal

### 030.aut-units
kind: comparison
statement: Aut_R(M)=End_R(M)^x, equality of subsets of End_R(M).
as-functor: Natural isomorphism of functors Core(Mod_R)->Groups: 030.aut and units after 030.end.
why: none
origin: derived 030.aut 030.end 020.units
compute: total.
engines: none
formal: mathlib LinearMap.GeneralLinearGroup.generalLinearEquiv
needs: 030.aut 030.end 020.units
test: On Z^2: linear maps of determinant ±1. not: an endomorphism with a left inverse is a unit for all M (right shift on K^(N)).
from: api:025-A11 leaf:025-r11 api:030-A06 leaf:030-r06 ; Mathlib, the declaration under formal

### 030.action-by-functors
kind: functor
statement: Every functor T:Mod_R->C gives Core(T):Core(Mod_R)->Core(C) and a homomorphism Aut(M)->Aut(T(M)); contravariant T is made covariant by inversion. Examples: tensor, symmetric, exterior powers, dual, extension of scalars.
as-functor: Core:Cat->Groupoids.
why: none
origin: native
compute: as T.
engines: none
formal: mathlib CategoryTheory.Functor.core
needs: 030.aut 030.forget-to-modules
test: On Lambda^n(R^n)=R, e acts by det e. not: M|->M^* on isomorphisms by e|->e^* is covariant (use (e^{-1})^*).
from: ; Mathlib, the declaration under formal

### 030.cardinality
kind: functor
statement: card(U(M)), a cardinal; card(M)=card(M')card(M'') for exact 0->M'->M->M''->0.
as-functor: Core(Mod_R)->discrete cardinals: 002.cardinality after 030.forget-to-core-sets.
why: none
origin: derived 030.forget-to-core-sets 002.cardinality
compute: M finitely presented over Z with rank 0: product of invariant factors.
engines: Sage: cardinality of FGP modules over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py)
formal: mathlib Cardinal.mk, Submodule.card_eq_card_quotient_mul_card (as natural numbers) ; new for infinite modules
needs: 030.forget-to-core-sets 002.cardinality
test: card(Z/2+Z/3)=6. not: card detects rank (Z and Z^2).
from: api:030-A04 leaf:030-r04 ; Mathlib, the declaration under formal

### 030.rank
kind: functor
statement: rank_R(M)=supremum of the cardinals of linearly independent families in M. For R≠0 commutative, or a left Ore domain, rank R^(X)=card X for every set X. For a commutative or left Ore domain rank is additive on exact sequences and rank M=0 iff M is torsion.
as-functor: Core(Mod_R)->discrete cardinals. Monotone for monomorphisms.
why: Domain (truth): over Z/4 the module 2Z/4 has rank 0 and rank is not additive on 0->2Z/4->Z/4->Z/2->0. Commutative or Ore: R=End(K^(N)) has R=R^2 as modules, so the cardinal of a basis is not an invariant there.
origin: native
compute: finitely presented over a commutative computable domain with ELA: 030.rank-by-fractions.
engines: Oscar: rank (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: rank (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/rank-doc.m2)
formal: mathlib Module.rank
needs: 025.is-linearly-independent 003.cardinal
test: rank_Z(Z^2+Z/3)=2, rank_Z(Q)=1, rank_Z(real numbers)=2^{aleph_0}. not: rank M=0 implies M=0.
from: api:025-A25 leaf:025-r25 api:030-A02 leaf:030-r02 api:030-A04 leaf:030-r04 api:030-A07 leaf:030-r07 ; Mathlib, the declaration under formal

### 030.rank-by-fractions
kind: cell
statement: For a commutative domain R with fraction field K: rank_R(M)=dim_K(K tensor_R M), and equals the cardinality of a basis of the free quotient when M is finitely generated over a PID.
as-functor: Isomorphism of functors Core(Mod_R)->discrete cardinals.
why: Domain (truth): needed for K. PID and finite generation: without them M/tors need not be free (Q; (x,y) in K[x,y]).
origin: derived 030.rank 025.localization
compute: rank of a relation matrix over K.
engines: Oscar: rank (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl)
formal: mathlib IsLocalizedModule.rank_eq, Module.basisOfFiniteTypeTorsionFree' (a finite basis of a torsion-free module over a PID), finrank_quotient_torsion_eq (the case of ℤ)
needs: 030.rank 025.localization 023.fraction-field
test: rank(Z+Z/2)=dim(Q)=1. not: rank_R(M)=dim_k(k tensor M) for a residue field k (Z/2 over Z at k=F_2).
from: ; Mathlib, the declaration under formal

### 030.annihilator
kind: functor
statement: Ann(M), a two-sided ideal; M=N implies Ann(M)=Ann(N).
as-functor: Core(Mod_R)->discrete set of two-sided ideals; for commutative R these are the objects of 047.
why: none
origin: derived 025.annihilator
compute: as 025.annihilator.
engines: Oscar: annihilator (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; QPA: AnnihilatorOfModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd)
formal: lean-categories LeanCategories.Modules.annihilatorFunctor (its target there is left ideals, which loses two-sidedness for noncommutative R)
needs: 025.annihilator 030.isomorphism
test: Ann(Z/n)=nZ. not: Ann(M)=Ann(N) and rank M=rank N imply M=N (Z/2, (Z/2)^2).
from: api:030-A02 leaf:030-r02 api:030-A04 leaf:030-r04 api:030-A07 leaf:030-r07 ; standard theory

### 030.faithful
kind: decision
statement: M is faithful if Ann(M)=0, i.e. R->End_Z(M) is injective. Every M is faithful over R/Ann(M).
as-functor: Predicate on Core(Mod_R), stable under extensions of M (overmodules).
why: none
origin: derived 030.annihilator
compute: as 025.annihilator.
engines: none
formal: mathlib FaithfulSMul
needs: 030.annihilator
test: Q/Z is faithful over Z. not: every nonzero module over a domain is faithful.
from: ; Mathlib, the declaration under formal

### 030.length
kind: functor
statement: length(M) as an isomorphism invariant, in N union {infinity}.
as-functor: Core(Mod_R)->discrete set.
why: none
origin: derived 025.length
compute: as 025.length.
engines: none
formal: mathlib LinearEquiv.length_eq
needs: 025.length 030.isomorphism
test: length(Z/8)=3. not: equal length implies isomorphic.
from: ; Mathlib, the declaration under formal

### 030.number-of-generators
kind: functor
statement: mu(M)=least cardinal of a generating set. mu(M'')<=mu(M)<=mu(M')+mu(M'') on exact sequences. For R local and M finitely generated mu(M)=dim_k(k tensor M).
as-functor: Core(Mod_R)->discrete cardinals; not additive.
why: Local and finitely generated for the formula (truth): over Z_(p), k tensor Q=0 while mu(Q) is infinite.
origin: native
compute: PID: number of non-unit invariant factors plus rank. Local ELA: linear algebra. Commutative noetherian in general: bounded, not known to be computable by one uniform formula.
engines: Macaulay2: mingens (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/mingens-doc.m2) ; Sage: ngens after Smith form over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py)
formal: mathlib Submodule.spanRank
needs: 025.is-generating-family 003.cardinal
test: mu(Z/2+Z/3)=1. not: a submodule needs at most as many generators ((x,y) in K[x,y]).
from: ; Mathlib, the declaration under formal

### 030.invariant-factors
kind: functor
statement: For a finitely generated module over a PID R: the rank r and the chain of proper nonzero ideals (d_1) ⊇ (d_2) ⊇ ... ⊇ (d_k), d_i | d_{i+1}, with M=R^r+sum R/(d_i). (r;(d_i)) is a complete invariant. An isomorphism to this form is a choice. The theorem and its computation are 058.structure-theorem and 058.invariant-factors; this entry is the functor on isomorphisms.
as-functor: Fully faithful on components: Core(f.g. modules)->discrete set of such data.
why: Finitely generated over a PID (truth): Q is not a sum of cyclics; (x,y) over K[x,y] neither.
origin: derived 058.invariant-factors
compute: Smith form of a presentation matrix (matrices-r.smith-form).
engines: AbstractAlgebra: invariant_factors, snf (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/InvariantFactorDecomposition.jl) ; Sage: invariants of FGP modules over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py) ; Magma: over Euclidean domains
formal: mathlib Module.equiv_free_prod_directSum (existence, prime-power form) ; new for the divisor chain and its uniqueness
needs: 058.invariant-factors 030.rank
test: Z/4+Z/6 has (2),(12), r=0. not: generators d_i are invariants (only the ideals are).
from: api:030-A08 leaf:030-r08 api:030-A09 leaf:030-r09 ; Mathlib, the declaration under formal

### 030.fitting-ideal
kind: functor
statement: For commutative R and M finitely generated with relations d:R^(J)->R^n (J any set): Fitt_i(M)=ideal generated by the (n-i)-minors of d; R for i>=n; 0 if no such minors exist. Independent of the presentation. Fitt_0<=Fitt_1<=...; Ann(M)^n<=Fitt_0(M)<=Ann(M) for n generators.
as-functor: Core(f.g. modules)->discrete set of ideals; Fitt_i(M'') contains Fitt_i(M) for epimorphisms M->M''; Fitt_0(M+N)=Fitt_0(M)Fitt_0(N).
why: Commutativity (truth) for determinants; finitely generated M to have n. Finite J only for computation.
origin: native
compute: minors of a finite matrix over any computable commutative ring.
engines: Oscar: fitting_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl) ; Singular: fitting (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; Macaulay2: fittingIdeal
formal: new from matrices-r.determinantal-ideals ; lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.fittingDiscriminantIdeal (Fitt_0 of the discriminant module of a valued lattice)
needs: 025.from-generators-relations matrices-r.determinantal-ideals 047.ideal
test: M=Z/2+Z/4: Fitt_0=(8), Fitt_1=(2), Fitt_2=Z. not: Fitt_0(M)=Ann(M) ((Z/2)^2: (4) and (2)).
from: api:025-A29 leaf:025-r29 api:030-A10 leaf:030-r10 api:030-A11 leaf:030-r11 ; standard theory

### 030.fitting-base-change
kind: theorem
statement: Fitt_i(S tensor_R M)=Fitt_i(M)S for every map R->S of commutative rings.
as-functor: Compatibility of 030.fitting-ideal with 025.extension-of-scalars, natural in R->S.
why: none
origin: derived 030.fitting-ideal 025.extension-of-scalars
compute: apply q to the minors.
engines: none
formal: new from 030.fitting-ideal
needs: 030.fitting-ideal 025.extension-of-scalars
test: Z/6 to F_2: (6)F_2=0=Fitt_0(F_2). not: Ann(S tensor M)=Ann(M)S (R=K[x,y], M=R/(x)+R/(y), S=R/(x-y): (x) and (x^2)).
from: api:030-A11 leaf:030-r11 ; standard theory

### 030.fibre-dimension
kind: functor
statement: For commutative R, M finitely generated and p prime: d_M(p)=dim_{k(p)}(k(p) tensor_R M). d_M(p)<=d iff Fitt_d(M) is not contained in p. So d_M is upper semicontinuous.
as-functor: Core(Mod_R)->functions Spec R->cardinals; compatible with base change by composition with Spec S->Spec R.
why: Finite generation (truth): for Q over Z, d is 1 at (0) and 0 at (p).
origin: derived 025.extension-of-scalars 030.fitting-ideal
compute: rank of a presentation matrix over k(p), or the Fitting ideals once for all p.
engines: none
formal: new from 025.extension-of-scalars and 022.residue-field ; mathlib Module.rankAtStalk (the case of flat M)
needs: 025.extension-of-scalars 030.fitting-ideal 022.residue-field 022.spectrum
test: For Z/6: d=1 at (2),(3), 0 elsewhere. not: d_M constant implies M projective (R=K[x]/(x^2), M=K).
from: api:025-A29 leaf:025-r29 api:030-A12 leaf:030-r12 ; Mathlib, the declaration under formal

### 030.rank-strata
kind: method
statement: {p: d_M(p)=d}=V(Fitt_{d-1}) minus V(Fitt_d), locally closed. M_p is free of rank d iff Fitt_d(M)_p=R_p and Fitt_{d-1}(M)_p=0. M is projective of constant rank d iff Fitt_{d-1}=0 and Fitt_d=R.
as-functor: Core(f.g. modules)->stratifications of Spec R.
why: Finite generation is needed for Fitting ideals to be defined; finite presentation is needed for the locus of local freeness to be open (truth): for R=prod_N F_2 and M=R/F_2^(N), M_p is 0 or free of rank 1 and the free locus of rank 1 is not open.
origin: derived 030.fitting-ideal
compute: ideal operations over a commutative ELA ring.
engines: Singular: isLocallyFree, flatLocus, flatteningStrat (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; Oscar: non_flat_locus (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl)
formal: mathlib Module.isOpen_freeLocus (the free locus is open) ; new for the strata and the Fitting ideals
needs: 030.fitting-ideal 030.fibre-dimension 025.localization 025.is-projective
test: For M=Z: Fitt_0=0, Fitt_1=Z. not: V(Fitt_{d-1})∩D(Fitt_d) is the locus where M is free of rank d (K over K[x]/(x^2)).
from: api:030-A12 leaf:030-r12 ; Mathlib, the declaration under formal

### 030.krull-dimension
kind: functor
statement: dim(M)=Krull dimension of Supp(M), commutative R; =dim R/Ann(M) for M finitely generated. dim(0)=-infinity.
as-functor: Core(Mod_R)->{-infinity} union N union {infinity}; for exact 0->M'->M->M''->0 it is the maximum.
why: Finitely generated in the second formula as in 025.support.
origin: derived 025.support 022.krull-dimension
compute: Groebner bases over polynomial rings.
engines: Oscar: dim of the annihilator (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: dim
formal: mathlib Module.supportDim
needs: 025.support 022.krull-dimension
test: dim(Z+Z/2)=1. not: dim M=length M.
from: ; Mathlib, the declaration under formal

### 030.depth
kind: functor
statement: depth_I(M) as invariant; depth(M)<=dim(M) for R local noetherian, M≠0 finitely generated, equality defining Cohen-Macaulay. Auslander-Buchsbaum: pd(M)+depth(M)=depth(R) if pd(M) is finite.
as-functor: Core(Mod_R)->N union {infinity}.
why: Local noetherian, finitely generated (truth), as in 025.regular-sequence-and-depth.
origin: derived 025.regular-sequence-and-depth
compute: Ext or Koszul homology.
engines: Oscar: depth (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl) ; Singular: depth, isCM (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: lean-categories LeanCategories.Algebra.moduleDepth (the invariant) ; new for the inequality with the dimension and the Auslander-Buchsbaum formula
needs: 025.regular-sequence-and-depth 030.krull-dimension 025.homological-dimensions
test: depth(K)=0 over K[x]_(x), pd=1. not: every module is Cohen-Macaulay (K[x,y]/(x^2,xy) localized at the origin).
from: ; standard theory

### 030.betti-numbers
kind: functor
statement: Let R be a commutative noetherian local ring with residue field k and M finitely generated. β_i(M)=dim_k Tor_i(k,M) is finite and equals the rank of the ith module of a minimal free resolution; β_0(M) is the least number of generators. For M≠0, pd(M)=sup{i : β_i(M)≠0}. M is free iff β_1(M)=0.
as-functor: Core of finitely generated modules→ℕ^ℕ; additive on direct sums.
why: Finitely generated: for R=ℤ localized at p and M=ℚ all β_i are 0 and M≠0. M≠0: for M=0 there is no i with β_i≠0. Noetherian: the ranks are finite.
origin: derived 025.tor
compute: ranks of a minimal free resolution: matrices with entries in the maximal ideal.
engines: Macaulay2: betti (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: mres (https://www.singular.uni-kl.de/Manual/latest/index.htm)
formal: new from CategoryTheory.Tor and CategoryTheory.projectiveDimension ; mathlib IsLocalRing.spanFinrank_eq_finrank_quotient (β_0, the least number of generators)
needs: 025.tor 025.homological-dimensions local-rings.residue-field local-rings.nakayama noetherian-rings.is-noetherian
test: for ℤ/2 over ℤ/4 all β_i=1, so the projective dimension is infinite. not: β_i(M)=0 for large i for every M.
from: ; standard theory

### 030.loewy-length
kind: functor
statement: The least n with rad^n(M)=0, for finite length M equal to the least n with soc^n(M)=M.
as-functor: Core(Mod_R)->N union {infinity}.
why: Finite length for equality of the two series lengths (truth): Q over Z in 025.loewy-series.
origin: derived 025.loewy-series
compute: as 025.loewy-series.
engines: QPA: LoewyLength (https://github.com/gap-packages/qpa/blob/master/lib/module.gd)
formal: new from 025.loewy-series
needs: 025.loewy-series
test: Z/8: 3, Z/6: 1. not: it is additive on exact sequences.
from: ; standard theory

### 030.endomorphism-field
kind: method
statement: For M simple, D=End_R(M) is a division ring, and M is absolutely simple over a field K acting centrally if K'tensor M is simple for all extensions K'; for finite-dimensional M iff D=K.
as-functor: Core(simple modules)->division rings.
why: Finite dimension is used to compute D by linear algebra (computability); K central in R is needed for K' tensor M to be a module over K' tensor R (truth).
origin: derived 025.schur-lemma 030.end
compute: finite-dimensional over a computable field.
engines: GAP: MTX.IsAbsolutelyIrreducible (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: is_absolutely_irreducible (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl)
formal: mathlib Module.End.instDivisionRing ; new for absolutely simple modules (IsSimpleModule.algebraMap_end_bijective_of_isAlgClosed is the case of an algebraically closed field)
needs: 025.schur-lemma 030.end
test: C as K[x]-module, K the reals, x acting as i: D=C. not: every simple module is absolutely simple.
from: ; Mathlib, the declaration under formal

### 030.grothendieck-group-class
kind: functor
statement: For an additive category A of modules closed under isomorphism with a set of isomorphism classes, [M] in K_0^{split}(A), with [M+N]=[M]+[N]; for A with exact sequences, [M] in G_0(A), with [M]=[M']+[M'']. Every additive invariant factors through it.
as-functor: Core(A)->discrete abelian group; universal for additive functions.
why: A must have a set of classes (size), for example countably generated modules; and for all countably generated modules both groups are 0 since M+M^(N)=M^(N) (truth), so a finiteness condition is what makes it nonzero.
origin: derived 021.free-commutative-monoid
compute: finite length: free abelian on simple modules; PID, finitely generated: Z by rank.
engines: none
formal: new class map ; mathlib Algebra.GrothendieckGroup (of a commutative monoid)
needs: 025.exact-sequence 025.biproduct 021.free-commutative-monoid
test: In G_0(finite abelian groups), [Z/4]=2[Z/2]. not: this holds in K_0^{split}.
from: ; standard theory

