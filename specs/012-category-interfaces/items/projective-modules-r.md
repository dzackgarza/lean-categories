# projective-modules-r: Projective modules
objects: R-modules P such that maps from P lift along every epimorphism. Infinite generation allowed. Entries needing finite generation or commutativity of R say so.
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: projective-modules-r.dual-basis (chosen dual basis), projective-modules-r.splitting-of-cover (chosen section of a free cover)
equality: as in Mod_R; modules by isomorphism (030), and stably by P+R^n=Q+R^n (projective-modules-r.stable-isomorphism)
forgets-to: projective-modules-r.inclusion to Mod_R; to flat-modules-r by projective-modules-r.is-flat
parallel-routes: free modules -> projective -> flat -> Mod_R and free modules -> Mod_R: full subcategories, `cell projective-modules-r.inclusion` with identity components

### projective-modules-r.projective-module
kind: constructor
statement: From P and any one of: a section of an epi R^(X)->P; a dual basis; a proof of the lifting property.
as-functor: Predicate 025.is-projective.
why: none
origin: native
compute: as 025.is-projective.
engines: CAP: IsProjective (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; QPA: IsProjectiveModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd)
formal: mathlib Module.Projective.of_lifting_property', Module.Projective.of_split (from a section), Module.projective_def' (dual basis)
needs: 025.is-projective
test: Image of an idempotent endomorphism of R^(X). not: Z/2 over Z.
from: ; Mathlib, the declaration under formal

### projective-modules-r.inclusion
kind: functor
statement: P|->P, full and faithful, closed under direct sums, direct summands and extensions; not under products or submodules in general.
as-functor: Projective modules->Mod_R.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.ProjectiveModuleCat
needs: projective-modules-r.projective-module 025.direct-sum
test: sum of any family of projectives is projective. not: Z^N is projective over Z.
from: ; standard theory

### projective-modules-r.dual-basis
kind: comparison
statement: Families (x_i in P),(phi_i in P^*) with, for each x, phi_i(x)=0 for almost all i and x=sum phi_i(x)x_i. P is projective iff one exists; (x_i) then generates P.
as-functor: Bijection with pairs (epi R^(X)->P, section of it).
why: none
origin: derived 025.split-sequence 025.free-forgetful-adjunction
compute: X finite: the idempotent map (phi_j(x_i)) of R^X with image P.
engines: none
formal: mathlib Module.projective_def'
needs: 025.split-sequence 025.free-forgetful-adjunction 025.dual
test: In Z/6, P=3Z/6: x=3, phi=inclusion. not: a dual basis is linearly independent.
from: ; Mathlib, the declaration under formal

### projective-modules-r.splitting-of-cover
kind: method
statement: A chosen section of a given epi p:M->P. The sections form a torsor under Hom(P,ker p).
as-functor: Chosen data; functorial only for squares respecting the choice.
why: none
origin: derived 025.split-sequence
compute: M,P finitely presented over a commutative ELA ring: a linear system. P free: lift a basis.
engines: CAP: ProjectiveLift (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; QPA: LiftingMorphismFromProjective (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib Module.projective_lifting_property ; new for the torsor of sections
needs: 025.split-sequence projective-modules-r.projective-module
test: Z^2->Z by a+b: s(1)=(1,0). not: s is canonical.
from: ; Mathlib, the declaration under formal

### projective-modules-r.enough-projectives
kind: theorem
statement: Every module is a quotient of a projective one, functorially of the free module R^(U M); so projective resolutions exist.
as-functor: Counit of 025.free-forgetful-adjunction.
why: none
origin: derived 025.canonical-presentation
compute: total.
engines: none
formal: mathlib ModuleCat.enoughProjectives
needs: 025.canonical-presentation projective-modules-r.projective-module
test: Z->Z/2. not: every module embeds in a projective one (Z/2 over Z).
from: ; Mathlib, the declaration under formal

### projective-modules-r.is-flat
kind: theorem
statement: Projective implies flat. The converse holds for finitely presented modules over any R, for all modules iff R is left perfect.
as-functor: Inclusion of full subcategories into flat-modules-r.
why: Finite presentation (truth): Q over Z.
origin: derived 025.is-flat 025.tensor-direct-sum
compute: total.
engines: none
formal: mathlib Module.Flat.of_projective, Module.Flat.projective_of_finitePresentation (converse over commutative R) ; new the converse over noncommutative rings and perfect rings
needs: 025.is-flat 025.tensor-direct-sum projective-modules-r.projective-module
test: Z^(N) is flat. not: finitely generated flat implies projective for all commutative R (a countable product of fields modulo the ideal of finitely supported elements).
from: ; Mathlib, the declaration under formal

### projective-modules-r.eilenberg-swindle
kind: theorem
statement: For every projective P there is a free F with P+F=F. Every projective module is a direct sum of countably generated ones (Kaplansky); over a local ring every projective module is free.
as-functor: Statement on isomorphism classes; it shows K_0 of all countably generated projectives is 0.
why: F is not finitely generated in general (truth): over Z/6, 2Z/6+F=F forces F infinite.
origin: native
compute: F=(P+Q)^(N) for P+Q free.
engines: none
formal: mathlib Module.free_of_flat_of_isLocalRing (finite modules over a commutative local ring) ; new the swindle and Kaplansky's theorems
needs: projective-modules-r.inclusion 025.direct-sum
test: 2Z/6 + (Z/6)^(N)=(Z/6)^(N). not: P+R^n is free for every finitely generated projective P.
from: ; standard theory

### projective-modules-r.dualizable
kind: theorem
statement: For commutative R, P is finitely generated projective iff it is dualizable in (Mod_R,tensor): there is coev:R->P tensor P^* which with ev:P^* tensor P->R satisfies both triangle identities, (1_P tensor ev)(coev tensor 1_P)=1_P and (ev tensor 1)(1 tensor coev)=1 on P^*. Then P=P^**, P^* tensor M=Hom(P,M), (P tensor Q)^*=P^* tensor Q^*. For any R, P finitely generated projective gives P^* finitely generated projective as right module and P=P^**.
as-functor: Duality is an equivalence from f.g. projectives over R to those over R^op, contravariant.
why: Finite generation (truth): K^(N) is not reflexive.
origin: derived 025.hom-tensor-comparison
compute: from a finite dual basis: coev(1)=sum x_i tensor phi_i.
engines: CAP: CoevaluationForDual (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib coevaluation (over a field) ; new for a commutative ring
needs: 025.hom-tensor-comparison 025.double-dual projective-modules-r.dual-basis
test: coev on R^2: e_1 tensor e_1^*+e_2 tensor e_2^*. not: every reflexive module is projective (kernel of K[x,y,z]^3->(x,y,z), a second syzygy).
from: api:025-A17 leaf:025-r17 ; Mathlib, the declaration under formal

### projective-modules-r.trace
kind: method
statement: For commutative R and P finitely generated projective, tr:End_R(P)->R is End(P)=P^* tensor P-ev->R: tr(f)=sum phi_i(f(x_i)) for a dual basis. tr(gf)=tr(fg) for f:P->Q, g:Q->P; tr(f tensor g)=tr(f)tr(g); additive on short exact sequences of endomorphisms.
as-functor: Natural for isomorphisms: a map of functors Core->Sets from End to the constant R; stable under base change.
why: Finite generation (truth): id of K^(N) has no trace. Commutativity: for general R the value lies in R/[R,R].
origin: derived projective-modules-r.dualizable 025.evaluation-pairing
compute: finite sum.
engines: AbstractAlgebra: tr of a matrix of f ; Hecke: tr
formal: mathlib LinearMap.trace (free modules with a finite basis; 0 by convention otherwise) ; new the trace for projective modules that are not free
needs: projective-modules-r.dualizable 025.evaluation-pairing
test: tr(id)=2 on R^2. not: tr(fg)=tr(f)tr(g).
from: api:025-A15 leaf:025-r15 ; Mathlib, the declaration under formal

### projective-modules-r.determinant
kind: method
statement: For commutative R, P finitely generated projective and f in End(P): det(f) is the unique element with det(f)=det(f+id_Q on P+Q=R^n) for any complement Q; for P of constant rank n it is the action of Lambda^n(f) on the invertible module Lambda^n(P). det(fg)=det(f)det(g), det(id)=1; f is an isomorphism iff det(f) is a unit.
as-functor: Homomorphism of monoids End(P)->(R,·), natural for isomorphisms and base change.
why: Finitely generated projective, commutative (truth): needed for top powers. Rank zero: det=1 on P=0.
origin: derived 025.exterior-power projective-modules-r.rank
compute: an idempotent presentation: determinant of (f+1) on R^n.
engines: AbstractAlgebra: det of a matrix of f ; Hecke: det
formal: mathlib LinearMap.det (free modules with a finite basis; 1 by convention otherwise) ; new the determinant for projective modules that are not free
needs: 025.exterior-power projective-modules-r.dual-basis projective-modules-r.rank
test: det(2 on Z^3)=8. not: det(f+g)=det f+det g.
from: api:025-A15 leaf:025-r15 ; Mathlib, the declaration under formal

### projective-modules-r.characteristic-polynomial
kind: method
statement: chi_f(t)=det(t-f on R[t] tensor P) in R[t]; chi_f(f)=0 on P (Cayley-Hamilton). For rank n: monic of degree n, the coefficient of t^{n-i} being (-1)^i tr(Lambda^i f). The reversed form det(1-tf)=sum (-t)^i tr(Lambda^i f) is defined for any rank.
as-functor: Natural for isomorphisms and base change; multiplicative on short exact sequences.
why: As for the determinant.
origin: derived projective-modules-r.determinant 025.extension-of-scalars
compute: as the determinant, over R[t].
engines: AbstractAlgebra: charpoly of a matrix of f
formal: mathlib LinearMap.charpoly (free modules) ; new for projective modules
needs: projective-modules-r.determinant projective-modules-r.trace 025.extension-of-scalars 022.polynomial-ring
test: For the swap on Z^2: t^2-1. not: chi_f determines f up to conjugacy.
from: api:025-A15 leaf:025-r15 ; Mathlib, the declaration under formal

### projective-modules-r.rank
kind: functor
statement: For commutative R and P finitely generated projective, rk_P(p)=rank of the free R_p-module P_p; locally constant on Spec R; rk_{P+Q}=rk_P+rk_Q, rk_{P tensor Q}=rk_P rk_Q, rk_{P^*}=rk_P.
as-functor: Core->locally constant functions Spec R->N; equal to 030.fibre-dimension.
why: Finitely generated projective (truth) for local constancy: over R=F_2^N with I the finitely supported sequences, R/I is finitely generated, free at every p, and its rank is 1 exactly on V(I), which is closed and not open.
origin: derived 030.fibre-dimension
compute: Fitting ideals of a presentation: idempotents of R.
engines: none
formal: mathlib Module.rankAtStalk, Module.isLocallyConstant_rankAtStalk, Module.rankAtStalk_prod, Module.rankAtStalk_tensorProduct
needs: 030.fibre-dimension projective-modules-r.projective-module
test: 3Z/6 over Z/6 has rank 1 at (2) and 0 at (3). not: equal rank implies isomorphic.
from: ; Mathlib, the declaration under formal

### projective-modules-r.invertible-modules
kind: functor
statement: For commutative R, L is invertible if L tensor L'≅R for some L'; iff finitely generated projective of rank 1; then L'=L^* and End(L)=R. Classes form Pic(R) under tensor.
as-functor: Pic:CommRings->Ab, by extension of scalars; determinant line Lambda^n:rank n projectives->invertible modules.
why: Finite generation is automatic from L tensor L'=R (only finitely many terms express 1); commutativity as in 025.tensor.
origin: derived 025.tensor-monoidal projective-modules-r.dualizable projective-modules-r.rank
compute: a finitely generated ideal L containing a nonzerodivisor of a commutative ELA ring: L·(R:L)=R.
engines: none
formal: mathlib Module.Invertible, CommRing.Pic, CommRing.Pic.functor
needs: 025.tensor-monoidal projective-modules-r.dualizable projective-modules-r.rank 025.exterior-power
test: (2,1+sqrt(-5)) in Z[sqrt(-5)], L^2=(2)≅R. not: L is always free.
from: ; Mathlib, the declaration under formal

### projective-modules-r.locally-free
kind: comparison
statement: For commutative R and a module P: finitely generated projective iff finitely presented with all P_m free iff there are f_1..f_n generating R with P_{f_i} free of finite rank.
as-functor: Finitely generated projective modules = locally free sheaves of finite rank on Spec R.
why: Finitely presented in the second condition (truth): R=prod_N F_2, P=R/F_2^(N) is finitely generated with free localizations of rank 0 or 1 and not projective.
origin: native
compute: Fitting ideals (030.rank-strata).
engines: Singular: isLocallyFree (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: mathlib Module.projective_of_localization_maximal (from finitely presented with projective localizations), Module.freeLocus_eq_univ (finite flat modules have free stalks), Module.finitePresentation_of_projective ; new the equivalence with a finite cover by D(f_i)
needs: 025.local-global projective-modules-r.is-flat 030.rank-strata
test: An ideal of a Dedekind domain. not: it is globally free.
from: ; Mathlib, the declaration under formal

### projective-modules-r.stable-isomorphism
kind: decision
statement: P,Q finitely generated projective are stably isomorphic iff P+R^n=Q+R^n for some n iff [P]=[Q] in K_0(R).
as-functor: Core->K_0(R), a functor of rings by extension of scalars.
why: Finitely generated and finite n (truth): with infinite free summands everything is identified, by projective-modules-r.eilenberg-swindle.
origin: derived 030.grothendieck-group-class
compute: Dedekind domains: rank and class in Pic. Otherwise not known in general.
engines: none
formal: new from 030.grothendieck-group-class
needs: 030.grothendieck-group-class projective-modules-r.inclusion
test: Over a field: equal dimension. not: stably free implies free for all commutative R (tangent module of the real 2-sphere coordinate ring).
from: ; standard theory

### projective-modules-r.projective-over-pid
kind: theorem
statement: Over a PID every submodule of a free module, in particular every projective module, is free, of any rank. Over a Dedekind domain every nonfinitely generated projective module is free, and a finitely generated one is R^{n-1}+I with class of I unique. Over K[x_1..x_n] finitely generated projectives are free (Quillen-Suslin; 057.quillen-suslin).
as-functor: Comparison of full subcategories free=projective.
why: PID (truth): Z/6 and Z[sqrt(-5)].
origin: native
compute: finitely generated: 058.structure-theorem.
engines: none
formal: mathlib Submodule.nonempty_basis_of_pid (submodules of free modules of finite rank) ; new infinite rank and Dedekind domains and Quillen–Suslin
needs: projective-modules-r.projective-module 057.submodules-over-pid 057.quillen-suslin
test: Subgroups of Z^(N) are free. not: subgroups of Z^N are free.
from: ; Mathlib, the declaration under formal

