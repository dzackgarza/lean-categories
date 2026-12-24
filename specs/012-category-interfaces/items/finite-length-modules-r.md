# finite-length-modules-r: Modules of finite length
objects: modules with a finite composition series; equivalently noetherian and artinian.
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: finite-length-modules-r.with-composition-series (a chosen series)
equality: isomorphism is determined by the multiset of indecomposable summands (Krull-Schmidt); the simple factors with multiplicity give a coarser relation
forgets-to: finite-length-modules-r.inclusion to Mod_R; to noetherian-modules-r and artinian-modules-r
parallel-routes: finite length -> noetherian -> Mod_R and finite length -> artinian -> Mod_R: `cell finite-length-modules-r.inclusion`, identity components

### finite-length-modules-r.finite-length-module
kind: constructor
statement: From M and a composition series; or from noetherian and artinian proofs; or an extension of such modules.
as-functor: Predicate length(M)<infinity.
why: Both chain conditions are needed (truth): Z is noetherian only, Z[1/p]/Z artinian only.
origin: native
compute: finite modules; finite-dimensional modules over algebras over a field K, of length at most dim_K M.
engines: none
formal: mathlib IsFiniteLength, isFiniteLength_iff_isNoetherian_isArtinian, isFiniteLength_iff_exists_compositionSeries, Module.length_eq_add_of_exact, Module.length_ne_top_iff (the last two give extensions)
needs: 025.length 025.composition-series
test: Z/n for n>0. not: Z; Z[1/p]/Z.
from: ; Mathlib, the declaration under formal

### finite-length-modules-r.inclusion
kind: functor
statement: M|->M, exact, full, faithful; closed under submodules, quotients, extensions; an abelian category in which every object is a finite sum of indecomposables.
as-functor: Finite length modules->Mod_R.
why: Finite sums only (truth): sum_N Z/2 has infinite length.
origin: native
compute: total.
engines: none
formal: mathlib IsFiniteLength, IsFiniteLength.of_injective, IsFiniteLength.of_surjective (closure under submodules and quotients) ; new for the full subcategory, for its abelian structure and for sums of indecomposables
needs: finite-length-modules-r.finite-length-module noetherian-modules-r.inclusion artinian-modules-r.inclusion
test: Extensions of Z/2 by Z/2. not: closed under infinite sums.
from: ; Mathlib, the declaration under formal

### finite-length-modules-r.with-composition-series
kind: constructor
statement: Pairs (M,M_0<...<M_n) with a chosen composition series; maps of M preserving the steps. Forgetting the series is faithful, not full.
as-functor: Category of filtered objects with simple factors->finite length modules.
why: none
origin: derived 025.composition-series
compute: as 025.composition-series.
engines: Hecke: composition_series (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; GAP: MTX.BasesCompositionSeries (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Magma: CompositionSeries (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib CompositionSeries (of the lattice Submodule), isFiniteLength_iff_exists_compositionSeries (existence) ; new for the category of pairs
needs: 025.composition-series finite-length-modules-r.finite-length-module
test: 0<2Z/4<Z/4. not: the series is unique ((Z/2)^2 has three).
from: ; Mathlib, the declaration under formal

### finite-length-modules-r.composition-factors
kind: functor
statement: M|->multiset of simple factors; [M:S] is the multiplicity; additive on short exact sequences; G_0 of this category is free abelian on simple classes.
as-functor: Core->discrete free commutative monoid on simple classes.
why: none
origin: derived 025.composition-series 021.free-commutative-monoid
compute: as 025.composition-series with isomorphism tests.
engines: GAP: MTX.CollectedFactors (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: composition_factors_with_multiplicity (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; Magma: CompositionFactors (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib CompositionSeries.jordan_holder, JordanHolderLattice.Iso.linearEquiv (factors agree up to order and isomorphism) ; new for the multiplicity function, its additivity and G_0
needs: 025.composition-series 021.free-commutative-monoid simple-modules-r.isomorphism-decision
test: Z/12: {Z/2,Z/2,Z/3}. not: a complete invariant.
from: ; Mathlib, the declaration under formal

### finite-length-modules-r.decomposition
kind: method
statement: A chosen direct decomposition into indecomposables; multiplicities are canonical, the submodules are not. M≅N iff all multiplicities agree.
as-functor: Core->free commutative monoid on indecomposable classes; complete invariant.
why: none
origin: derived 025.krull-schmidt
compute: finite-dimensional over a computable field: idempotents of End(M)/J.
engines: QPA: DecomposeModule, DecomposeModuleWithInclusions, DecomposeModuleWithMultiplicities (https://github.com/gap-packages/qpa/blob/master/lib/moduledecomp.gd) ; Magma: DirectSumDecomposition (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: new from 025.krull-schmidt
needs: 025.krull-schmidt finite-length-modules-r.finite-length-module
test: Z/12=4Z/12+3Z/12. not: unique as submodules for (Z/2)^2.
from: ; standard theory

### finite-length-modules-r.is-direct-summand
kind: decision
statement: Decide whether N is isomorphic to a direct summand of M, and the largest common direct summand of M and N.
as-functor: Order of the free monoid of decompositions: divisibility.
why: none
origin: derived finite-length-modules-r.decomposition
compute: compare multiplicities.
engines: QPA: IsDirectSummand, MaximalCommonDirectSummand, IsInAdditiveClosure (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: new from finite-length-modules-r.decomposition
needs: finite-length-modules-r.decomposition
test: Z/2 is a summand of Z/6. not: Z/2 is a summand of Z/4 because it embeds.
from: ; standard theory

### finite-length-modules-r.projective-cover-and-hull
kind: method
statement: For R left artinian: P(M)->M is a projective cover, P(M)=P(top M); indecomposable projectives correspond to simple modules by top. For R an Artin algebra also hulls E(M)=E(soc M) of finite length.
as-functor: Bijection of isomorphism classes: simple <-> indecomposable projective <-> indecomposable injective.
why: Artin algebra for hulls of finite length (truth): over general artinian rings E(S) can have infinite length.
origin: derived 025.projective-cover 025.injective-hull
compute: finite-dimensional algebra over a computable field.
engines: QPA: ProjectiveCover, InjectiveEnvelope (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gd) ; Magma: ProjectiveCover, InjectiveHull (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html)
formal: lean-categories LeanCategories.Algebra.IsInjectiveHull (the predicate of an injective hull) ; new for projective covers, for existence and for the correspondence with simple modules, from 025.projective-cover, 025.injective-hull, 025.top
needs: 025.projective-cover 025.injective-hull 025.top finite-length-modules-r.finite-length-module
test: Over Z/4: P(Z/2)=Z/4=E(Z/2). not: P(M) is a functor.
from: ; standard theory

### finite-length-modules-r.duality
kind: functor
statement: For an Artin algebra R over commutative artinian k, D=Hom_k(-,E(k/J(k))) is an exact contravariant equivalence between finite length left and right modules, with natural isomorphism M→DDM; it exchanges projectives with injectives, tops with socles. For a finite-dimensional algebra over a field, D(M)=Hom_K(M,K) with (phi r)(x)=phi(rx).
as-functor: D:fl(R)^op->fl(R^op).
why: Artin algebra (truth): needs k with injective cogenerator and finite length over k.
origin: native
compute: transpose of the action matrices.
engines: QPA: DualOfModule, DualOfModuleHomomorphism (https://github.com/gap-packages/qpa/blob/master/lib/functors.gd) ; GAP: MTX.DualModule (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Magma: Dual (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib Module.evalEquiv (double dual over a field, finite dimension), LinearMap.dualMap ; new for Artin algebras, for the module structures and for the equivalence of categories, from 025.hom-module and injective-modules-r.matlis-duality
needs: 025.hom-module 025.right-modules finite-length-modules-r.finite-length-module
test: D(simple) is simple. not: D(M) equals Hom_R(M,R) (they agree up to twist only for Frobenius algebras).
from: ; standard theory

### finite-length-modules-r.nakayama-functor
kind: functor
statement: For an Artin algebra R, nu=D Hom_R(-,R) is a right exact endofunctor of finite length left modules; nu(M)≅DR tensor_R M. It restricts to an equivalence from projectives to injectives with inverse Hom_R(DR,-), and nu(P(S))≅E(S) for S simple. For a minimal presentation P_1->P_0->M->0 the sequence 0->tau M->nu P_1->nu P_0->nu M->0 is exact.
as-functor: nu:fl(R)->fl(R), left adjoint to Hom_R(DR,-).
why: Artin algebra as for the duality.
origin: derived finite-length-modules-r.duality 025.dual
compute: finite-dimensional algebra over a computable field: Hom_R(-,R), then transposed matrices.
engines: QPA: NakayamaFunctorOfModule, NakayamaFunctorOfModuleHomomorphism, OppositeNakayamaFunctorOfModule (https://github.com/gap-packages/qpa/blob/master/lib/functors.gd)
formal: new from 025.dual and finite-length-modules-r.duality
needs: finite-length-modules-r.duality 025.dual finite-length-modules-r.projective-cover-and-hull
test: R=K[x]/(x^n): nu is isomorphic to the identity. not: nu is exact for every Artin algebra.
from: ; Auslander-Reiten-Smalo, Representation Theory of Artin Algebras, IV; QPA

### finite-length-modules-r.transpose-and-translate
kind: method
statement: For an Artin algebra, minimal presentation P_1->P_0->M->0: Tr M=coker(P_0^*->P_1^*), tau M=D Tr M, tau^{-1}M=Tr D M. tau is a bijection from non-projective to non-injective indecomposables. Ext^1(M,N)≅D Hom-bar(N,tau M), maps modulo those factoring through injectives (Auslander-Reiten formula).
as-functor: Equivalences of stable categories: Tr contravariant, tau covariant from maps modulo projectives to maps modulo injectives.
why: Artin algebra as for the duality.
origin: derived finite-length-modules-r.duality finitely-presented-modules-r.transpose
compute: finite-dimensional algebra over a computable field.
engines: QPA: TransposeOfModule, DTr, TrD (https://github.com/gap-packages/qpa/blob/master/lib/functors.gd)
formal: new from finitely-presented-modules-r.transpose and finite-length-modules-r.duality
needs: finite-length-modules-r.duality finitely-presented-modules-r.transpose finite-length-modules-r.projective-cover-and-hull
test: For K[x]/(x^n) and M=K[x]/(x^i), i<n: tau M=M. not: tau is an endofunctor of the module category.
from: ; standard theory

### finite-length-modules-r.almost-split-sequence
kind: method
statement: For M indecomposable non-projective over an Artin algebra, the sequence 0->tau M->E->M->0, not split, such that every non-split-epi X->M factors through E. Unique up to isomorphism of sequences.
as-functor: Assignment on isomorphism classes; edges of the Auslander-Reiten quiver.
why: M non-projective (truth): an epi onto a projective splits. Artin algebra is a sufficient hypothesis for existence with finite length terms.
origin: derived finite-length-modules-r.transpose-and-translate short-complexes-modules-r.extension-class
compute: a socle element of Ext^1(M,tau M) over End(M).
engines: QPA: AlmostSplitSequence (https://github.com/gap-packages/qpa/blob/master/lib/moduleARtheory.gd)
formal: new from finite-length-modules-r.transpose-and-translate
needs: finite-length-modules-r.transpose-and-translate short-complexes-modules-r.extension-class
test: K[x]/(x^2), M=K: 0->K->K[x]/(x^2)->K->0. not: it exists for projective M.
from: ; standard theory

### finite-length-modules-r.approximations
kind: method
statement: f:M_0->X, M_0 in add(M), is a right add(M)-approximation if Hom(M,M_0)->Hom(M,X) is onto; minimal if every g with f g=f is invertible. A minimal one is unique up to isomorphism. Dually on the left. A right one exists iff Hom(M,X) is finitely generated as a right End(M)-module; this holds for all finite length M,X over an Artin algebra.
as-functor: Not a functor; X|->M_0 up to non-unique isomorphism.
why: Finite length of M for the existence of minimal versions (truth); finite generation of Hom(M,X) over End(M) since M_0=M^n gives Hom(M,M_0)=End(M)^n (truth).
origin: native
compute: generators of Hom(M,X) over End(M), then minimal version.
engines: QPA: RightApproximationByAddM, MinimalRightApproximation, RightMinimalVersion, LeftMinimalVersion (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gd)
formal: new from 025.hom-group and 025.fitting-lemma
needs: 025.hom-group 025.fitting-lemma finite-length-modules-r.decomposition
test: R of finite length, M=R, X finitely generated: the projective cover is the minimal right approximation. not: every map from add(M) is one.
from: ; standard theory

### finite-length-modules-r.tilting-module
kind: decision
statement: T of finite length is tilting (classical) if pd T<=1, Ext^1(T,T)=0 and there is 0->R->T_0->T_1->0 with T_i in add(T); then R, a submodule of T_0, has finite length, so R is left artinian. Then Hom(T,-) and Ext^1(T,-) give equivalences between a torsion pair in Mod_R and one over End(T)^op.
as-functor: Predicate on Core.
why: The sequence 0->R->T_0->T_1->0 is needed (truth): T=0 has pd T<=1 and Ext^1(T,T)=0, and Hom(T,-)=Ext^1(T,-)=0.
origin: native
compute: finite-dimensional algebra: three conditions.
engines: QPA: TiltingModule (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gd)
formal: mathlib CategoryTheory.Abelian.TorsionTheory (torsion pairs in an abelian category) ; new for tilting modules and for the equivalences, from 025.ext and 025.homological-dimensions
needs: 025.ext 025.homological-dimensions 025.endomorphism-ring
test: T=R. not: every faithful module without self-extensions is tilting of projective dimension <=1.
from: ; standard theory

