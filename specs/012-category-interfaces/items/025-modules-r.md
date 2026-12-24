# 025-modules-r: Left modules over a ring
objects: an associative unital ring R is fixed, commutative or not. An object is an abelian group M with a function R x M -> M, (r,x) |-> rx, such that r(x+y)=rx+ry, (r+s)x=rx+sx, (rs)x=r(sx), 1x=x; the same datum is a unital ring homomorphism R -> End_Z(M). No generation, rank or cardinality condition: Q over Z, R[x] over R, and products R^X are objects.
morphisms: an R-linear map f:M->N is a function with f(x+y)=f(x)+f(y) and f(rx)=r f(x). Maps are written on the left and compose as functions. A linear map is never a matrix; matrices need chosen bases (group `based`, matrices-r).
kind: both-none
paired-with: none; chosen generators, relations and bases are data of 051 to 056, and their functors to this category forget the data
equality: four different notions, compared in 025.equality-notions. Elements: x=y in U(M) (025.element-equality). Morphisms: f=g with the same source and target (025.map-equality). Subobjects of M: equality of images in M (028.equality). Objects: a linear isomorphism, which is data and never an equality (030.isomorphism-decision). None is decidable in general. "Effective linear algebra ring" (ELA ring) below means: R has computable arithmetic and decidable equality, membership in a finitely generated submodule of R^n is decidable with a certificate, and generators of the syzygy module of a finite list in R^n are computable (left modules throughout). Examples: Z, computable fields, K[x_1..x_n], Z[x_1..x_n], finite rings, and quotients and localizations at primes of these commutative ones. Between objects, "A=B" in a statement of this file abbreviates the named canonical isomorphism A->B, never equality of modules. Statements are in ZFC; where a form of choice is used, `why` says so.
forgets-to: 025.forget-to-sets, 025.forget-to-abelian-groups, 025.forget-to-pointed-sets, 026.fibre-inclusion
parallel-routes: Mod_R -> Ab -> Sets and Mod_R -> Sets: `cell 025.forget-cell` (identity on underlying sets). Mod_R -> TotalModules -> Sets and Mod_R -> Sets: `cell 026.fibre-forget-cell`. Sets -> Mod_R -> Sets (free, then forget) and X |-> finitely supported functions: `cell 025.free-underlying-cell`. Mod_S -> Mod_R -> Sets and Mod_S -> Sets for a ring map R -> S: `cell 025.restriction-forget-cell`. Mod_R x Mod_R -> Mod_R -> Sets (product first) and Mod_R x Mod_R -> Sets x Sets -> Sets: `cell 025.product-underlying-cell`. For commutative R there is no functor Mod_R -> Rings, so no additive/multiplicative ambiguity arises here; it arises for algebras (035, 075).

### 025.from-action
kind: constructor
statement: Given an abelian group A and a unital ring homomorphism rho:R->End_Z(A), there is a module (A,rho) with rx := rho(r)(x). Every module is of this form for exactly one rho, namely r |-> (x |-> rx).
as-functor: Isomorphism of categories between Mod_R and the category of pairs (A,rho) whose maps f:A->B satisfy f rho(r) = rho'(r) f for all r. With R as a one-object additive category this is the category of additive functors R -> Ab.
why: none
origin: native
compute: total: storing rho costs nothing. Checking that a given function is a ring homomorphism is decidable when R is finitely presented by generators and relations and equality of endomorphisms of A is decidable.
engines: Magma: Module(A,m) (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; GAP: LeftAlgebraModule (https://github.com/gap-system/gap/blob/master/lib/algrep.gd) ; CAP: AsLeftPresentation covers the presented case (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap)
formal: mathlib ModuleCat.mkOfSMul
needs: 020.hom 025.forget-to-abelian-groups
test: Z^2 with Z[i] -> End(Z^2) sending i to (a,b)|->(-b,a) is a Z[i]-module and i(i(a,b)) = -(a,b). not: sending i to (a,b)|->(b,a) defines a Z[i]-module (its square is +1, not -1).
from: cat:left_modules:LeftModules cat:modules:Modules m:modules:Module api:025-A01 leaf:025-r01 ; Mathlib Algebra/Category/ModuleCat/Basic.lean

### 025.from-scalar-operation
kind: constructor
statement: Given an abelian group A and a function R x A -> A satisfying the four axioms (two distributive laws, (rs)x=r(sx), 1x=x), the pair is a module, and currying gives the homomorphism of 025.from-action. The two constructors are mutually inverse.
as-functor: Natural bijection between {functions R x A -> A with the axioms} and Rings(R, End_Z(A)), natural in A for isomorphisms of abelian groups and contravariant in R.
why: none
origin: native
compute: The axioms are decidable when R and A are finite; for other computable R and A only their failure is semidecidable, so a proof is an input.
engines: Magma: RModule(Q) from action matrices (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib Module.ofMinimalAxioms
needs: 025.from-action
test: On Z/5, n.x := nx mod 5 is a Z-module structure. not: n.x := 0 for all n and x is a Z-module structure on Z/5 (1.x must be x).
from: ; Mathlib Algebra/Module/MinimalAxioms.lean

### 025.right-modules
kind: comparison
statement: A right R-module is an abelian group with (x,r) |-> xr, x(rs)=(xr)s. It is the same thing as a left module over the opposite ring R^op by r.x := xr. For commutative R this turns a left module into a right one with xr := rx.
as-functor: Isomorphism of categories Mod-R = Mod_{R^op}, identity on underlying groups and maps, natural in R through (-)^op:Rings->Rings.
why: Commutativity is needed only for the last sentence (truth): for R = M_2(K) and M = K^2, setting xr := rx gives x(rs) = r(sx), but (xr)s = s(rx), which differs.
origin: native
compute: total: relabelling.
engines: Magma: RightModule, LeftOppositeModule (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib Semiring.toOppositeModule ; IsCentralScalar
needs: 025.from-action 020.multiplicative-monoid
test: For commutative R the two actions on M agree and xr = rx is a right action. not: column vectors K^2 with xr := rx form a right M_2(K)-module.
from: cat:right_modules:RightModules ; Mathlib Algebra/Module/Opposite.lean

### 025.modules-over-a-rng
kind: comparison
statement: For a ring T without a required unit, a T-module (three axioms, no 1x=x) is the same as a unital module over the unitalization T^+ = Z+T with (n,t)x = nx+tx. If T has a unit e, a T-module splits as eM + {x : ex=0}, and it is unital exactly when the second summand is 0.
as-functor: Isomorphism of categories between non-unital T-modules and Mod_{T^+}.
why: none
origin: native
compute: total.
engines: none
formal: new from Unitization and 025.from-action (Mathlib has the ring Unitization and not the equivalence of module categories)
needs: 025.from-action
test: An abelian group with zero multiplication by T is a T-module and corresponds to Z+T -> End(A), (n,t)|->n. not: that module is unital over T when T = Z and A = Z/2.
from: op:left_modules:LeftModules.super_categories op:right_modules:RightModules.super_categories ; Sage defines LeftModules over a rng

### 025.regular
kind: constructor
statement: _R R is the abelian group (R,+) with r.x = rx. Its submodules are the left ideals of R.
as-functor: Element-valued: a point of Mod_R. As R varies it is a section of TotalModules -> Rings (026.regular-section).
why: none
origin: native
compute: total for computable R.
engines: Magma: RightRegularModule (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html) ; Hecke: regular_module (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/ModAlgAss.jl) ; Oscar: FreeMod of rank 1 (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl)
formal: lean-categories CasCatalogue.Modules.CatalogueRegistration.regularModule
needs: 020.additive-group 025.from-action
test: U(_Z Z)=Z, and the submodule generated by 4 and 6 is 2Z. not: every subgroup of (Q[x],+) is a submodule of the regular Q[x]-module (Q is not).
from: api:025-A01 leaf:025-r01 ; standard theory

### 025.zero-module
kind: universal
statement: The group {0} with the only action is initial and terminal in Mod_R: for every M there is exactly one map 0->M and one map M->0. M is a zero object iff it has one element.
as-functor: The unique functor 1 -> Mod_R left and right adjoint to Mod_R -> 1.
why: none
origin: native
compute: total.
engines: CAP: ZeroObject (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; QPA: ZeroModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Magma: ZeroModule (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html)
formal: mathlib ModuleCat.isZero_iff_subsingleton
needs: 025.from-action
test: Z tensor_Z 0 = 0 and Hom(0,M) has one element. not: Z/2 is a zero object of Mod_Z.
from: ; Mathlib Algebra/Category/ModuleCat/Basic.lean

### 025.zero-ring-modules
kind: theorem
statement: If 1=0 in R then every R-module is 0 and Mod_R is equivalent to the terminal category. If Mod_R has only zero objects then R=0.
as-functor: Equivalence Mod_0 -> 1.
why: none
origin: native
compute: total; 1=0 in R must be decided by the ring.
engines: none
formal: mathlib Module.subsingleton ; new for the equivalence with the terminal category and the converse
needs: 025.regular 025.zero-module
test: Over R=0 every free module is 0, so bases of 0 of every cardinality exist. not: rank of a free module is well defined over every ring.
from: ; Mathlib

### 025.integer-modules
kind: comparison
statement: Every abelian group has exactly one Z-module structure (nx the n-fold sum), every additive map is Z-linear, and Mod_Z -> Ab is an isomorphism of categories.
as-functor: Isomorphism of categories 025.forget-to-abelian-groups at R=Z.
why: none
origin: native
compute: total.
engines: Oscar: hom, sub, quo for finitely generated abelian groups (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl)
formal: mathlib AddCommGroup.uniqueIntModule, ModuleCat.forget₂AddCommGroupIsEquivalence ; new for the isomorphism of categories (Mathlib proves an equivalence)
needs: 025.from-action 025.forget-to-abelian-groups
test: Every homomorphism of abelian groups Q->Q is Z-linear. not: every additive map C->C is C-linear (conjugation is not).
from: ; Mathlib Algebra/Module/NatInt.lean

### 025.rational-structure-unique
kind: theorem
statement: For a ring epimorphism q:R->S (for example a surjection, or a localization), an R-module has at most one S-module structure extending the R-action, and 025.restriction-of-scalars along q is full and faithful. It exists for q:R->R/I iff IM=0, and for q:Z->Q iff every n>0 acts bijectively.
as-functor: Restriction Mod_S -> Mod_R is a full embedding iff q is an epimorphism of rings.
why: Epimorphism is a hypothesis of truth: for R->C with R the reals, the group C has two complex structures extending the real one.
origin: native
compute: the test IM=0 is decidable for finitely generated M and I with decidable equality in M.
engines: none
formal: mathlib ModuleCat.restrictScalars (the functor) ; new for the statement
needs: 025.restriction-of-scalars 022.quotient
test: A Z-module M is a Z/6-module iff 6M=0, and then uniquely. not: Z/4 is a Z/2-module.
from: ; Mathlib Algebra/Module/Torsion/Basic.lean (IsTorsionBySet.module)

### 025.from-generators-relations
kind: constructor
statement: For a set X and a subset (or family) S of U(R^(X)), the module <X|S> := R^(X)/span(S) with j:X->U<X|S>. Universal property: for M and a:X->U(M) such that the linear extension of a kills every s in S, there is exactly one linear h with h(j(x))=a(x).
as-functor: A functor from the category of presentations (X, S -> U(R^(X))) to Mod_R; it represents M |-> {a in M^X : S(a)=0}. X and S may be infinite.
why: none for the statement
origin: native
compute: A normal form or zero test exists for finite X and S over an ELA ring; for infinite X or S the module is still representable, with membership in span(S) semidecidable from an enumeration of S and R.
engines: Oscar: cokernel, quo (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; CAP: AsLeftPresentation (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap) ; Macaulay2: subquotient (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/subquotient-doc.m2) ; Sage: FGP_Module over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py)
formal: mathlib Module.Relations.Quotient
needs: 025.free 025.quotient 028.span
test: <a,b | 2a, 3b> over Z has an element of order 6 and is cyclic. not: <a,b | 2a, 4b> over Z is cyclic.
from: m:modules:QuotientModule_free_ambient m:modules:FreeModule_ambient_field_quotient api:025-A21 leaf:025-r21 ; survey 5.5

### 025.canonical-presentation
kind: functor
statement: Every module M is a quotient of a free module: the counit e_M:R^(U M)->M is onto with kernel K_M, and R^(U K_M)->R^(U M)->M->0 is exact. So every module is a cokernel of a map of free modules, functorially in M.
as-functor: Functor Mod_R -> (diagrams of free modules), M |-> (R^(U K_M)->R^(U M)), with natural isomorphism from its cokernel to the identity.
why: none
origin: native
compute: representable for every computable module; the free modules are infinite as soon as U(M) is.
engines: none
formal: mathlib Module.Presentation.tautological
needs: 025.free-forgetful-adjunction 025.kernel 025.cokernel
test: For M=Z/2 the cover R^(U M) is Z^2 and its kernel is free of rank 2. not: every module has a presentation with a finite free first term (Q over Z).
from: ; Mathlib Algebra/Module/Presentation/Tautological.lean

### 025.forget-to-sets
kind: functor
statement: U:Mod_R->Sets, M |-> underlying set, f |-> f. It is faithful, conservative, and creates all small limits and all filtered colimits. It preserves images and does not preserve coproducts or cokernels.
as-functor: Covariant functor Mod_R -> Sets, represented by the regular module (025.represented-by-regular); right adjoint of 025.free.
why: none
origin: native
compute: total.
engines: none
formal: mathlib ModuleCat.forget_obj
needs: 001.map
test: f is an isomorphism of modules iff U(f) is a bijection. not: U(Z+Z) is the disjoint union of two copies of U(Z).
from: ; Mathlib Algebra/Category/ModuleCat/Basic.lean

### 025.forget-to-abelian-groups
kind: functor
statement: V:Mod_R->Ab forgets the action. It is faithful, conservative and exact, and creates all small limits and colimits. It has left adjoint R tensor_Z - and right adjoint Hom_Z(R,-).
as-functor: Restriction of scalars along Z -> R followed by Mod_Z = Ab.
why: none
origin: native
compute: total.
engines: none
formal: mathlib ModuleCat.forget₂_addCommGrp_additive
needs: 088.forget-to-sets
test: V preserves cokernels: V(M/N)=V(M)/V(N). not: V is full (complex conjugation C->C is additive and not C-linear).
from: ; Mathlib Algebra/Category/ModuleCat/Basic.lean, Limits.lean, Colimits.lean

### 025.forget-cell
kind: cell
statement: 088.forget-to-sets after 025.forget-to-abelian-groups equals 025.forget-to-sets; the component at M is the identity function of the set M.
as-functor: Invertible 2-cell between functors Mod_R -> Sets with identity components.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.ModulesOverRings.fibreInclusion_comp_underlying
needs: 025.forget-to-sets 025.forget-to-abelian-groups 088.forget-to-sets
test: (1,2)∈ℤ² is the same element of the set along both routes. not: negation x |-> -x is the identity cell (it is another natural automorphism of U, so the cell is part of the data).
from: ; standard theory

### 025.forget-to-pointed-sets
kind: functor
statement: M |-> (U(M),0), f |-> U(f), which is well defined since f(0)=0.
as-functor: Functor Mod_R -> pointed sets lifting U along the functor forgetting the point.
why: none
origin: derived 025.forget-to-abelian-groups 062.point ; the point is the zero element of the underlying group
compute: total.
engines: none
formal: mathlib LinearMap.map_zero
needs: 025.forget-to-sets 025.zero 062.point
test: A linear map sends the point 0 to the point 0. not: x |-> x+1 on Z is a map of these pointed sets.
from: ; 062-pointed-sets

### 025.conservative-exact-forgetful
kind: theorem
statement: f in Mod_R is mono iff U(f) is injective, epi iff U(f) is surjective, iso iff U(f) is bijective; the inverse function of a bijective linear map is linear.
as-functor: U preserves and reflects monomorphisms, epimorphisms and isomorphisms.
why: none
origin: native
compute: total as a statement; deciding is 025.is-injective and 025.is-surjective.
engines: none
formal: mathlib ModuleCat.epi_iff_surjective, ModuleCat.mono_iff_injective, LinearEquiv.ofBijective
needs: 025.forget-to-sets 025.quotient
test: Z->Q is mono and not epi in Mod_Z. not: Z->Q is an epimorphism in Mod_Z because it is one in Rings.
from: ; Mathlib Algebra/Category/ModuleCat/EpiMono.lean

### 025.zero
kind: method
statement: 0_M in U(M), the neutral element of the underlying group.
as-functor: Natural transformation from the constant one-point functor to U; equivalently the lift 025.forget-to-pointed-sets.
why: none
origin: derived 025.forget-to-abelian-groups 010.product ; the unit of the underlying abelian group
compute: total.
engines: Magma: Zero (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; AbstractAlgebra: zero (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Module.jl)
formal: lean-categories CasCatalogue.Modules.Operations.zero
needs: 025.forget-to-abelian-groups
test: f(0)=0 for every linear f. not: 1 in Z/2 is preserved by every linear endomorphism.
from: api:025-A02 leaf:025-r02 ; standard theory

### 025.addition
kind: method
statement: x+y, -x, x-y in U(M) are the operations of the underlying abelian group.
as-functor: Natural transformations U x U -> U and U -> U.
why: none
origin: derived 025.forget-to-abelian-groups 010.product ; group operations of the underlying abelian group
compute: total for computable M.
engines: Magma: u+v, -u, u-v (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; AbstractAlgebra: +, - (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Module.jl)
formal: mathlib AddCommGroup
needs: 025.forget-to-abelian-groups
test: (1,2)+(3,4)=(4,6) in Z^2. not: f(x+y)=f(x)+f(y) for f(x)=x^2 on Z.
from: api:025-A02 leaf:025-r02 ; Mathlib, the declaration under formal

### 025.scalar-action
kind: method
statement: act_M:U(R) x U(M)->U(M), (r,x)|->rx.
as-functor: Natural in M for fixed R; for a semilinear map (q,f) of 026 one has f(rx)=q(r)f(x), so it is a natural transformation on TotalModules between (R,M)|->U(R)xU(M) and U.
why: none
origin: native
compute: total for computable R and M.
engines: Magma: k*u, u*a (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; AbstractAlgebra: * (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Module.jl)
formal: lean-categories CasCatalogue.Modules.Operations.scalarAction
needs: 025.from-action 001.product
test: 3(1,2)=(3,6), 0x=0 and (-1)x=-x. not: rx=0 implies r=0 or x=0 (2.1=0 in Z/2 over Z).
from: api:025-A02 leaf:025-r02 ; standard theory

### 025.linear-combination
kind: method
statement: For a finite family (r_i,x_i) in R x M the element sum r_i x_i; for a function a:X->U(M) and c in R^(X) the element sum_x c(x)a(x), a finite sum because c has finite support.
as-functor: The counit e_M:R^(U M)->M of 025.free-forgetful-adjunction composed with F(a); natural in M.
why: Finite support is needed for the sum to exist: in Z there is no value of sum_{n>=1} 1.
origin: derived 025.free-forgetful-adjunction 025.free
compute: total for computable R and M.
engines: Sage: CombinatorialFreeModule.linear_combination (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/free_module.py)
formal: mathlib Finsupp.linearCombination
needs: 025.free-forgetful-adjunction
test: 2(1,0)+3(1,1)=(5,3). not: a combination with zero value has all coefficients 0 (3.2-2.3=0 in Z).
from: op:modules:Modules.ParentMethods.linear_combination ; Mathlib LinearAlgebra/Finsupp/LinearCombination.lean

### 025.homothety
kind: method
statement: For r in R let m_r:M->M, x|->rx, an additive map with m_{rs}=m_r m_s. It is R-linear on every M iff r lies in the centre Z(R).
as-functor: Ring homomorphism R->End_Z(M). Restricted to Z(R) it gives an isomorphism of rings from Z(R) to the endomorphisms of the identity functor of Mod_R.
why: Centrality (truth): over R=M_2(K) and M=K^2, multiplication by a noncentral matrix does not commute with the action.
origin: native
compute: total.
engines: Oscar: multiplication_morphism (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl)
formal: mathlib Module.toAddMonoidEnd ; new for the characterization of the centre
needs: 025.scalar-action 025.identity
test: Over Z, m_6=m_2 m_3 on every module. not: for R=M_2(Q), x|->rx is R-linear on Q^2 for every r.
from: api:025-A26 leaf:025-r26 ; lean-categories CoordinateLinearityTests noncentral_action_not_linear

### 025.center-of-module-category
kind: theorem
statement: Z(R) -> End(id_{Mod_R}), r|->(m_r)_M, is an isomorphism of commutative rings. Hence Mod_R is a Z(R)-linear category: Hom groups are Z(R)-modules and composition is Z(R)-bilinear.
as-functor: Statement about the endomorphism ring of the identity functor.
why: none
origin: native
compute: the inverse evaluates a natural endomorphism at 1 in the regular module.
engines: none
formal: mathlib CategoryTheory.CatCenter (End of the identity functor of any category, a commutative monoid; a ring for a preadditive category) ; new for the ring isomorphism from Z(R) for Mod_R
needs: 025.homothety 025.represented-by-regular
test: Natural endomorphisms of the identity of Mod_{M_2(Q)} are the rational scalars. not: they are all of M_2(Q).
from: ; Mathlib Algebra/Category/ModuleCat/Basic.lean (smulNatTrans is the additive part)

### 025.element-equality
kind: decision
statement: Given x,y in U(M), decide x=y; equivalently decide x-y=0.
as-functor: Subobject equality U(M) -> U(M) x U(M), and its characteristic function when decidable; it is preserved by linear maps and reflected by injective ones.
why: Decidability is not automatic (computability): over R=Z[G] for a finitely presented G with unsolvable word problem, g=1 in the regular module is undecidable.
origin: native
compute: M given with a computable normal form or a decidable membership test for its relations: finitely generated modules over an ELA ring, free modules on a set with decidable equality over a ring with decidable equality, finite modules.
engines: Oscar: ==, is_zero (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; AbstractAlgebra: == (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Module.jl) ; Macaulay2: % and == ; Sage: FGP_Module elements over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py)
formal: new decidability structure on the carrier of M, transported by 048.point-equality for quotients
needs: 025.forget-to-sets
test: In Z^2/<(2,0),(0,3)>, (1,1)=(3,4). not: (1,1)=(0,0) there.
from: ; survey 5.4, 5.5

### 025.represented-by-regular
kind: comparison
statement: Evaluation at 1, Hom_R(R,M)->M, f|->f(1), is an isomorphism with inverse x|->(r|->rx). It is one of left R-modules for (sf)(r)=f(rs), and of groups in any case.
as-functor: Natural isomorphism Hom_R(R,-) = id on Mod_R; after U it says U is represented by the regular module.
why: none
origin: native
compute: total both ways.
engines: none
formal: mathlib LinearMap.ringLmapEquivSelf
needs: 025.regular 025.scalar-action 025.forget-to-sets
test: The map Z->Z/6 sending 1 to 2 has kernel 3Z. not: every element of M is hit by an injective map R->M (torsion elements are not).
from: ; Mathlib

### 025.linear-map
kind: constructor
statement: Given a function f:U(M)->U(N) and a proof of f(x+y)=f(x)+f(y) and f(rx)=rf(x), the morphism f:M->N in Mod_R. It suffices to check f(rx+y)=rf(x)+f(y).
as-functor: The subset of Sets(U M,U N) of functions natural for the operations; Hom_R(M,N) -> Sets(UM,UN) is injective.
why: none
origin: native
compute: The axioms are decidable for finite M and R; otherwise they are supplied as a proof, or avoided by 025.map-from-generators.
engines: Magma: IsModuleHomomorphism (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Sage: Modules.ParentMethods.module_morphism (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules.py)
formal: mathlib ModuleCat.ofHom
needs: 025.forget-to-sets 025.scalar-action
test: d/dx:Q[x]->Q[x] is Q-linear, with kernel Q and image Q[x]. not: d/dx is Q[x]-linear.
from: op:modules:Modules.ParentMethods.module_morphism api:025-A20 leaf:025-r20 api:025-A22 leaf:025-r22 ; lean-categories Semantics/Modules/LinearMaps.lean

### 025.map-from-generators
kind: constructor
statement: Let g:X->U(M) generate M, with relation module Rel(g)=ker(R^(X)->M). For b:X->U(N) there is a linear f:M->N with f(g(x))=b(x) iff every relation sum c(x)g(x)=0 implies sum c(x)b(x)=0, and then f is unique.
as-functor: The bijection Hom_R(M,N) = {b in N^X : Rel(g) maps to 0}; natural in N.
why: none for the statement
origin: native
compute: X finite, generators of Rel(g) known and equality in N decidable: check the finitely many generating relations. For M and N finitely presented over an ELA ring this always terminates.
engines: Oscar: hom(M,N,V; check), is_welldefined (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/FreeModuleHom.jl) ; AbstractAlgebra: module_homomorphism (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/ModuleHomomorphism.jl) ; Macaulay2: map, isWellDefined (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/isWellDefined-doc.m2) ; Sage: FGP_Module elements over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py) ; QPA: HomomorphismFromImages (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib Module.Relations.Solution
needs: 025.free-forgetful-adjunction 025.quotient 028.span
test: There is a map Z/4->Z/2 with 1|->1, and Z/6->Z/6 with 1|->2, which is not invertible. not: there is a map Z/2->Z/4 with 1|->1.
from: api:025-A05 leaf:025-r05 ; survey 5.5 (checked map from images)

### 025.identity
kind: method
statement: id_M:M->M, x|->x.
as-functor: The unit of the category Mod_R.
why: none
origin: native
compute: total.
engines: CAP: IdentityMorphism (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib ModuleCat.hom_id
needs: 025.linear-map
test: id f = f = f id. not: id_M=0 for M=Z/2.
from: api:025-A04 leaf:025-r04 ; Mathlib, the declaration under formal

### 025.compose
kind: method
statement: For f:M->N, g:N->P, the linear map gf:M->P, x|->g(f(x)). It is associative and biadditive.
as-functor: Composition of Mod_R; a homomorphism of groups Hom(N,P) tensor_Z Hom(M,N) -> Hom(M,P), R-bilinear for commutative R.
why: none
origin: native
compute: total: composition of functions, or multiplication of representing data.
engines: CAP: PreCompose, PostCompose (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Hecke: compose (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/Morphisms.jl)
formal: mathlib ModuleCat.hom_comp
needs: 025.linear-map 001.compose
test: (g+g')f=gf+g'f. not: gf=fg for all endomorphisms of Z^2.
from: api:025-A04 leaf:025-r04 api:025-A11 leaf:025-r11 ; Mathlib, the declaration under formal

### 025.apply
kind: method
statement: For f:M->N and x in U(M), the element f(x) in U(N).
as-functor: Evaluation Hom_R(M,N) x U(M) -> U(N): natural in N, dinatural in M; on points it is U(f) composed with x:1->U(M).
why: none
origin: derived 025.forget-to-sets 001.compose
compute: total for computable maps.
engines: Oscar: image of an element (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl) ; Sage: FGP_Morphism over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_morphism.py)
formal: mathlib ModuleCat.Hom.hom
needs: 025.forget-to-sets 001.compose
test: (gf)(x)=g(f(x)). not: f(x)=f(y) implies x=y for f=2:Z/4->Z/4.
from: api:025-A04 leaf:025-r04 ; Mathlib, the declaration under formal

### 025.map-equality
kind: decision
statement: f=g for f,g:M->N iff f(x)=g(x) for all x iff f(a)=g(a) for all a in one generating set of M. Decide this.
as-functor: Decision on the equality subset of Hom_R(M,N) x Hom_R(M,N).
why: A finite generating set of the source is needed for a finite check (computability); without it only inequality is semidecidable.
origin: native
compute: M with a known finite generating set, N with decidable element equality.
engines: CAP: IsCongruentForMorphisms (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Oscar: == on homs (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl)
formal: mathlib LinearMap.ext_on
needs: 025.linear-map 025.element-equality 028.span
test: On Z/2, multiplication by 1 and by 3 are equal maps although 1 and 3 differ in Z. not: they are equal on Z.
from: api:025-A04 leaf:025-r04 ; survey 5.5 (equality of maps modulo relations)

### 025.equality-notions
kind: theorem
statement: Four relations are kept apart. (1) x=y in U(M). (2) f=g in Hom_R(M,N). (3) Two monos i:S->M, j:T->M have the same image; equivalently there is an isomorphism e with je=i, and it is unique. (4) M and N are isomorphic: some linear bijection exists, usually many. Implications: (3) gives an isomorphism of the sources, (1) is (2) for maps from R, and no converse holds.
as-functor: (1) and (2) are equalities in sets, (3) is isomorphism in the thin category of monos over M, (4) is connectedness in Core(Mod_R).
why: none
origin: derived 025.represented-by-regular 025.element-equality
compute: each has its own decision procedure: 025.element-equality, 025.map-equality, 028.equality, 030.isomorphism-decision.
engines: none
formal: new from the four cited items
needs: 025.element-equality 025.map-equality 025.represented-by-regular
test: 2Z and 3Z are isomorphic modules and different submodules of Z. not: isomorphic submodules of M are equal.
from: ; survey 5.4 to 5.6

### 025.is-injective
kind: method
statement: f:M->N is injective iff ker f=0 iff f is a monomorphism iff Hom_R(P,f) is injective for every P (P=R suffices).
as-functor: Predicate on objects of Arr(Mod_R) invariant under isomorphism of arrows.
why: none
origin: derived 025.kernel 025.zero-module ; the kernel is a zero object
compute: decidable when generators of ker f are computable and element equality in M is decidable.
engines: Oscar: is_injective (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl) ; CAP: IsMonomorphism (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Macaulay2: isInjective (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/isInjective-doc.m2) ; SymPy: is_injective (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/homomorphisms.py)
formal: mathlib ModuleCat.mono_iff_ker_eq_bot
needs: 025.kernel 025.zero-module
test: 2:Z->Z is injective and 2:Z/4->Z/4 is not. not: a map with zero kernel on one generating set is injective.
from: api:027-A06 leaf:027-r06 ; Mathlib EpiMono.lean

### 025.is-surjective
kind: method
statement: f:M->N is surjective iff coker f=0 iff f is an epimorphism iff Hom_R(f,E) is injective for every E.
as-functor: Predicate on Arr(Mod_R) invariant under isomorphism of arrows.
why: A finite generating set of N makes the test finite (computability).
origin: derived 025.cokernel 025.zero-module ; the cokernel is a zero object
compute: decidable when each generator of a finite generating set of N can be tested for membership in im f.
engines: Oscar: is_surjective (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl) ; CAP: IsEpimorphism (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; SymPy: is_surjective (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/homomorphisms.py)
formal: mathlib ModuleCat.epi_iff_range_eq_top
needs: 025.cokernel 025.zero-module
test: Z->Z/n is surjective. not: 2:Z->Z is surjective, although it is after tensoring with Q.
from: api:027-A06 leaf:027-r06 ; Mathlib EpiMono.lean

### 025.is-isomorphism
kind: method
statement: f is an isomorphism iff ker f=0 and coker f=0; then the inverse is the function sending y to its unique preimage, and it is linear.
as-functor: Predicate on Arr(Mod_R); the inverse is a functor on isomorphisms, (Iso)^op->Iso.
why: Finite generation is only for termination (computability).
origin: derived 025.kernel 025.cokernel ; both are zero objects
compute: decidable, with inverse, for M,N finitely generated with computable kernels and lifts (ELA ring).
engines: Oscar: is_bijective, inv (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl) ; CAP: IsIsomorphism, InverseForMorphisms (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib LinearEquiv.ofBijective
needs: 025.is-injective 025.is-surjective 025.kernel 025.cokernel
test: 5:Z/12->Z/12 is an isomorphism with inverse 5. not: 5:Z->Z is an isomorphism.
from: api:025-A09 leaf:025-r09 ; Mathlib EpiMono.lean

### 025.hom-group
kind: functor
statement: Hom_R(M,N) is an abelian group under pointwise addition, with zero map 0(x)=0. Composition is biadditive, so Mod_R is preadditive, and additive with 025.biproduct.
as-functor: Hom_R:Mod_R^op x Mod_R -> Ab, (u,v)|->(f|->vfu).
why: none
origin: native
compute: total on representing data; generators of the group are found by 025.hom-from-presentation.
engines: Magma: Hom, AHom (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; QPA: HomOverAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; GAP: MTX.Homomorphisms (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: basis_of_hom (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/ModAlgAss.jl)
formal: mathlib ModuleCat.homAddEquiv
needs: 025.compose 025.forget-to-abelian-groups
test: Hom_Z(Z/4,Z/6) has 2 elements, and Hom_Z(Z/2,Z)=0. not: Hom_R(M,N) is an R-module by (rf)(x)=rf(x) for R=M_2(K).
from: op:modules:Modules.Homsets.ParentMethods.zero api:025-A11 leaf:025-r11 ; survey 5.6

### 025.hom-module
kind: functor
statement: Let M be an (R,S)-bimodule and N an (R,T)-bimodule (left R, right S and T). Then Hom_R(M,N) is an (S,T)-bimodule by (sft)(x)=f(xs)t. In particular for commutative R it is an R-module with (rf)(x)=rf(x), and in general it is a Z(R)-module.
as-functor: For commutative R: Hom_R:Mod_R^op x Mod_R->Mod_R, (u,v)|->(f|->vfu), lifting 025.hom-group along the forgetful functor to Ab.
why: Commutativity or a second action (truth): for R=M_2(K), M=N=K^2 the group Hom_R=K has dimension 1 over K and M_2(K) has no unital action on K.
origin: native
compute: M and N finitely presented over a commutative ELA ring: a kernel between finite powers of N. Without finite presentation of M it is an inverse limit and need not be finitely generated.
engines: Oscar: hom, element_to_homomorphism (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Hom_and_ext.jl) ; Macaulay2: Hom (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/Hom-doc.m2) ; Singular: Hom (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; CAP: InternalHom (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib ModuleCat.homLinearEquiv
needs: 025.hom-group 025.right-modules
test: Hom_Z(Z/m,Z/n) is isomorphic to Z/gcd(m,n); for the matrix A with rows (1,2), (0,1), (3,-1), A(2,-1)=(0,-1,7), and v after A after u with u(t)=(t,2t) and v(a,b,c)=a-c is t|->4t. not: Hom_Z(Z^(N),Z) is countable (it is Z^N).
from: cat:modules:Modules.Homsets op:modules:Modules.Homsets.extra_super_categories api:025-A11 leaf:025-r11 ; Mathlib

### 025.hom-from-presentation
kind: comparison
statement: If R^(Y)-d->R^(X)->M->0 is exact then 0->Hom(M,N)->N^X->N^Y is exact, the second map being b|->(sum_x d(y)(x)b(x))_y. So Hom_R(M,N) is the group of solutions in N of the defining relations of M.
as-functor: Natural in N, and in M through maps of presentations.
why: none
origin: derived 025.hom-left-exact 025.free-forgetful-adjunction 025.kernel
compute: X,Y finite and kernels computable for maps between finite powers of N.
engines: Oscar: hom with task=:map (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Hom_and_ext.jl) ; CAP: InternalHomOnObjects for presentations (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap)
formal: mathlib Module.Relations.Solution
needs: 025.hom-left-exact 025.free-forgetful-adjunction 025.map-from-generators
test: Hom_Z(Z/n,N)={x in N: nx=0}. not: Hom_Z(Z/n,N)=N/nN for all N (it fails for N=Z).
from: api:025-A23 leaf:025-r23 api:025-A24 leaf:025-r24 ; survey 5.6

### 025.hom-left-exact
kind: theorem
statement: If 0->N'->N->N'' is exact then so is 0->Hom(M,N')->Hom(M,N)->Hom(M,N''). If M'->M->M''->0 is exact then so is 0->Hom(M'',N)->Hom(M,N)->Hom(M',N). Conversely exactness of all these sequences implies exactness of the original one.
as-functor: Hom_R(M,-) and Hom_R(-,N) preserve finite limits (in Mod_R, respectively in Mod_R^op); both preserve all small limits.
why: none
origin: native
compute: total: the mediators are 025.kernel and 025.quotient factorizations.
engines: none
formal: mathlib CategoryTheory.preservesLimits_preadditiveYonedaObj, CategoryTheory.preservesLimits_preadditiveCoyonedaObj (any ring), LinearMap.exact_lcomp_of_exact_of_surjective (commutative ring) ; new for the converse
needs: 025.hom-group 025.exact-sequence 025.kernel 025.cokernel
test: Hom(Z/2,-) sends 0->Z->Z->Z/2->0 (first map 2) to 0->0->0->Z/2. not: Hom(Z/2,-) preserves surjections.
from: ; Mathlib LinearAlgebra/LeftExact.lean

### 025.hom-direct-sum-product
kind: comparison
statement: Hom_R(sum_i M_i,N)=prod_i Hom_R(M_i,N) and Hom_R(M,prod_i N_i)=prod_i Hom_R(M,N_i), for arbitrary families.
as-functor: Natural isomorphisms of groups (of R-modules for commutative R): Hom sends coproducts in the first and products in the second variable to products.
why: none
origin: derived 025.direct-sum 025.product
compute: the maps are restriction to summands and composition with projections, both total.
engines: CAP: MorphismBetweenDirectSums (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib DirectSum.toModule, LinearMap.pi
needs: 025.direct-sum 025.product 025.hom-group
test: Hom_Z(Z^(N),Z/2) is uncountable. not: Hom_R(M,sum_i N_i)=sum_i Hom_R(M,N_i) for all M (M=sum_i N_i infinite, identity map).
from: ; Mathlib Algebra/DirectSum/Module.lean

### 025.compact-module
kind: method
statement: M is small if Hom_R(M,-) commutes with direct sums, and finitely presented iff Hom_R(M,-) commutes with all filtered colimits. Finitely generated implies small; M is finitely generated iff Hom_R(M,-) commutes with directed unions of submodules.
as-functor: Predicates on Mod_R invariant under isomorphism.
why: Small does not imply finitely generated for every R, and it does for noetherian R, so the three conditions are listed separately (truth).
origin: native
compute: finite presentation is a datum here; the predicate is not decidable from an infinite presentation.
engines: none
formal: mathlib Submodule.fg_iff_compact (finitely generated iff compact in the lattice of submodules), CategoryTheory.IsFinitelyPresentable (the categorical notion) ; new for small modules, for finitely generated iff Hom commutes with directed unions, and for Module.FinitePresentation iff finitely presentable
needs: 025.hom-group 025.filtered-colimit 058.finitely-generated
test: Hom_Z(Z/2,-) commutes with filtered colimits. not: Hom_Z(Q,-) commutes with the directed union Q=U (1/n!)Z.
from: ; Mathlib RingTheory/Finiteness/Basic.lean

### 025.endomorphism-ring
kind: method
statement: End_R(M)=Hom_R(M,M) with pointwise addition and composition as product; M is a left End_R(M)-module by (f,x)|->f(x), commuting with R. End_R(_R R)=R^op by f|->f(1).
as-functor: Functor on isomorphisms only: Core(Mod_R)->Rings, e:M->N acting by f|->e f e^{-1}.
why: Only isomorphisms act (truth): a map M->N gives no ring map End(M)->End(N) for the inclusion Z/2->Z/4 and none End(N)->End(M) for the projection Z/4->Z/2, since there is no unital ring map Z/2->Z/4.
origin: native
compute: M finitely presented over a commutative ELA ring: generators and multiplication table from 025.hom-from-presentation. Over a computable field with M finite dimensional it is a finite-dimensional algebra.
engines: Magma: EndomorphismAlgebra (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; QPA: EndOverAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Hecke: endomorphism_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/Morphisms.jl) ; Sage: Module.endomorphism_ring in sage.modules.module
formal: mathlib RingEquiv.moduleEndSelf
needs: 025.hom-group 025.compose 020.hom
test: End_Z(Z/n)=Z/n and End_Z(Q)=Q. not: End_R(R)=R as rings for every R (it is R^op; take upper triangular rings not isomorphic to their opposites).
from: op:modules:Modules.Homsets.Endset.extra_super_categories m:modules:endomorphism_ring api:025-A11 leaf:025-r11 ; Mathlib Algebra/Module/LinearMap/End.lean

### 025.double-centralizer
kind: method
statement: Let E=End_R(M). The bicommutant is End_E(M), with the ring map R->End_E(M), r|->m_r. M is balanced if this map is onto. If M is a generator of Mod_R then R->End_E(M) is an isomorphism and M is finitely generated projective over E.
as-functor: On isomorphisms: Core(Mod_R)->Rings under R.
why: Generator (truth): for R=Z, M=Z/2 the map Z->Z/2 is not injective.
origin: native
compute: M finite dimensional over a computable field: a linear system.
engines: Magma: CentreOfEndomorphismRing (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib Module.toModuleEnd (with R:=Module.End R M, S:=R: the map R→End_E(M)), Module.Finite.toModuleEnd_moduleEnd_surjective (M semisimple and finite over E) ; new for generators
needs: 025.endomorphism-ring 025.generator
test: For semisimple M finitely generated over E the map is onto (025.density). not: R->End_E(M) is onto for every M: Z->End_{End(M)}(M) for M=Q is Z->Q.
from: ; Mathlib RingTheory/SimpleModule/Basic.lean (Module.Finite.toModuleEnd_moduleEnd_surjective)

### 025.natural-pairing
kind: method
statement: Precomposition f^*:Hom(N,W)->Hom(M,W), h|->hf, and postcomposition f_*:Hom(W,M)->Hom(W,N), h|->fh, are homomorphisms of groups, linear for commutative R, with (gf)^*=f^*g^* and (gf)_*=g_*f_*.
as-functor: The two partial functors of 025.hom-group.
why: none
origin: derived 025.hom-group 025.compose
compute: total.
engines: Oscar: lift_homomorphism_contravariant, lift_homomorphism_covariant (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/HomologicalAlgebra.jl) ; CAP: InternalHomOnMorphisms (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib LinearMap.lcomp
needs: 025.hom-group 025.compose
test: For f=2:Z->Z, f^* on Hom(Z,Z/2) is 0. not: f injective implies f^* surjective (2:Z->Z, W=Z).
from: api:025-A11 leaf:025-r11 api:025-A24 leaf:025-r24 ; Mathlib LinearAlgebra/BilinearMap.lean

### 025.product
kind: universal
statement: For any family (M_i)_{i in I}, I an arbitrary set, prod_i M_i is the set of all families (x_i) with componentwise operations and projections p_i. Maps f_i:T->M_i correspond to one map T->prod M_i. The empty product is 0.
as-functor: Limit functor Mod_R^I -> Mod_R, right adjoint of the diagonal; U sends it to the product of sets.
why: none for existence; I finite is only needed to store all components.
origin: native
compute: finite I: componentwise. Countable I: an element is a computable function i|->x_i; its equality with 0 is only co-semidecidable.
engines: Oscar: direct_product (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/DirectSum.jl) ; CAP: DirectProduct (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib ModuleCat.productConeIsLimit
needs: 025.linear-map 001.product
test: (1,1,1,...) is an element of Z^N, and Z^N is uncountable. not: Z^N is a free Z-module.
from: cat:modules:Modules.CartesianProducts cat:vector_spaces:VectorSpaces.CartesianProducts op:modules:Modules.CartesianProducts.extra_super_categories api:025-A06 leaf:025-r06 ; Mathlib Algebra/Category/ModuleCat/Products.lean

### 025.product-underlying-cell
kind: cell
statement: U(prod_i M_i) = prod_i U(M_i) by x|->(p_i(x))_i.
as-functor: Invertible 2-cell from Mod_R^I -prod-> Mod_R -U-> Sets to Mod_R^I -U^I-> Sets^I -prod-> Sets.
why: none
origin: native
compute: total.
engines: none
formal: mathlib ModuleCat.piIsoPi
needs: 025.product 025.forget-to-sets 001.product
test: Under the two routes the element (1,2) of Z x Z is the same pair. not: U(sum_i M_i)=prod_i U(M_i) for infinite I and nonzero M_i.
from: ; product by two routes

### 025.direct-sum
kind: universal
statement: For any family (M_i)_{i in I}, sum_i M_i is the submodule of prod_i M_i of families with x_i=0 for all but finitely many i, with injections k_i. Maps f_i:M_i->T correspond to one map sum_i M_i->T, x|->sum_i f_i(x_i).
as-functor: Colimit functor Mod_R^I -> Mod_R, left adjoint of the diagonal; exact.
why: Finite support of elements is forced by the universal property (truth): the full product fails it for I infinite, since maps k_i do not determine a map out of Z^N.
origin: native
compute: total for computable M_i and I with decidable equality; elements are finite lists.
engines: Oscar: direct_sum (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/DirectSum.jl) ; Magma: DirectSum (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; QPA: DirectSumOfQPAModules (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; GAP: DirectSumOfAlgebraModules (https://github.com/gap-system/gap/blob/master/lib/algrep.gd) ; AbstractAlgebra: direct_sum (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/DirectSum.jl) ; CAP: DirectSum (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib ModuleCat.coprodIsoDirectSum
needs: 025.product 025.linear-combination
test: sum_N Z is countable. not: (1,1,1,...) lies in sum_N Z.
from: api:025-A12 leaf:025-r12 ; Mathlib Algebra/DirectSum/Module.lean

### 025.sum-to-product
kind: comparison
statement: The inclusion s:sum_i M_i -> prod_i M_i is a natural monomorphism. It is an isomorphism iff M_i=0 for all but finitely many i.
as-functor: Natural transformation between functors Mod_R^I -> Mod_R.
why: "All but finitely many M_i zero" is the exact criterion (truth), since a family with infinitely many nonzero entries is missed otherwise; the map itself exists for every I.
origin: derived 025.direct-sum 025.product ; the map with p_j s k_i = delta_ij
compute: total.
engines: none
formal: mathlib DirectSum.coeFnLinearMap
needs: 025.direct-sum 025.product
test: Z^(N) -> Z^N is injective with uncountable cokernel. not: it is an isomorphism for a countable family of nonzero modules.
from: ; Mathlib, the declaration under formal

### 025.biproduct
kind: universal
statement: For M_1,...,M_n: maps k_i:M_i->B and p_i:B->M_i with p_i k_i=id, p_j k_i=0 for i≠j and sum k_i p_i=id exhibit B both as product and as sum. Maps sum_j M_j -> sum_i N_i are arrays (f_ij:M_j->N_i) of linear maps, composed by the row-by-column rule.
as-functor: Functor Mod_R^n -> Mod_R, both adjoint to the diagonal; Mod_R is an additive category.
why: n finite (truth): 025.sum-to-product is not invertible for infinitely many nonzero terms.
origin: derived 025.sum-to-product 025.direct-sum 025.product
compute: total. An array of maps is not a matrix over R unless each M_j,N_i is R with its basis.
engines: CAP: MorphismBetweenDirectSums (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Oscar: direct_sum with injections and projections (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/DirectSum.jl)
formal: mathlib ModuleCat.biproductIsoPi
needs: 025.sum-to-product 025.hom-group
test: id_{M+M}=k_1p_1+k_2p_2. not: every submodule of M+N is S+T with S in M and T in N (the diagonal of Z+Z).
from: api:025-A12 leaf:025-r12 ; Mathlib

### 025.equalizer
kind: universal
statement: For f,g:M->N, Eq(f,g)={x: f(x)=g(x)} is a submodule and is the equalizer. It equals ker(f-g).
as-functor: Limit functor on parallel pairs of Mod_R; U creates it.
why: none
origin: native
compute: see 025.kernel for f-g; membership x in Eq is decidable when equality in N is.
engines: CAP: Equalizer (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib LinearMap.eqLocus
needs: 025.linear-map 001.equalizer
test: Eq(2,3 on Z/6)=0 and Eq(1,4 on Z/6)=2Z/6. not: Eq(f,g) contains only 0 when f≠g.
from: api:025-A06 leaf:025-r06 ; Mathlib

### 025.kernel
kind: universal
statement: ker(f)={x in M: f(x)=0} with the inclusion i. Every h:T->M with fh=0 is ih' for exactly one h'. ker(f) need not be finitely generated even if M is.
as-functor: Functor Arr(Mod_R)->Mod_R, right adjoint of T|->(T->0); as subobject it lands in 028.
why: none for existence. Finite generation of ker f needs a noetherian or coherent hypothesis: over R=K[x_1,x_2,...], the kernel of R->R/(x_1,x_2,...) is not finitely generated.
origin: derived 025.equalizer ; the equalizer of f and 0
compute: membership: as decidable as equality in N. Generators: M,N finitely presented over an ELA ring, by syzygies.
engines: Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; AbstractAlgebra: kernel (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/ModuleHomomorphism.jl) ; CAP: KernelObject, KernelLift (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Macaulay2: kernel (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/kernel-doc.m2) ; Sage: kernel over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_morphism.py) ; QPA: KernelInclusion (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; SymPy: kernel (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/homomorphisms.py)
formal: mathlib ModuleCat.kernelIsLimit
needs: 025.equalizer 025.zero
test: ker(Z->Z/6)=6Z. not: ker(2:Z/4->Z/4)=0.
from: api:025-A06 leaf:025-r06 api:025-A07 leaf:025-r07 ; Mathlib Algebra/Category/ModuleCat/Kernels.lean

### 025.quotient
kind: universal
statement: For a submodule N of M (or the submodule generated by a family), M/N is the set of cosets x+N with the unique structure making q:M->M/N linear. Linear g:M->T with g(N)=0 factor uniquely through q. q(x)=q(y) iff x-y in N.
as-functor: Functor from pairs (N in M), maps preserving the submodules, to Mod_R; left adjoint of T|->(0 in T).
why: none
origin: native
compute: a decidable membership test for N gives decidable equality in M/N with elements of M as representatives; over an ELA ring with M=R^n also normal forms.
engines: Oscar: quo (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; AbstractAlgebra: quo (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/QuotientModule.jl) ; Magma: quo (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; SymPy: quotient_module (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; GAP: NaturalHomomorphismBySubAlgebraModule (https://github.com/gap-system/gap/blob/master/lib/algrep.gd) ; Sage: FGP_Module (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py)
formal: mathlib Submodule.Quotient.mk_eq_zero
needs: 025.addition 025.scalar-action 001.quotient
test: In Z^2/<(2,2)>, q(1,1) has order 2 and q(1,0) infinite order. not: M/N=0 implies M=0.
from: op:modules:Modules.ParentMethods.quotient ; survey 5.3

### 025.quotient-map-between
kind: map
statement: For f:M->N with f(M')<=N', the induced map M/M'->N/N', x+M'|->f(x)+N'. It is injective iff f^{-1}(N')=M', and surjective iff f(M)+N'=N.
as-functor: The action of 025.quotient on maps of pairs.
why: none
origin: derived 025.quotient
compute: generators of M' give a finite check of f(M')<=N'.
engines: Sage: quotient_map on FGP modules (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py) ; Macaulay2: inducedMap (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/inducedMap-doc.m2)
formal: mathlib Submodule.mapQ
needs: 025.quotient 025.linear-map
test: 3:Z->Z induces Z/2->Z/6, an injective map. not: the identity of Z induces a map Z/2->Z/4.
from: api:025-A22 leaf:025-r22 ; Mathlib LinearAlgebra/Quotient/Basic.lean

### 025.image
kind: universal
statement: im(f)={f(x)} is a submodule of N, f factors as an epimorphism M->im(f) followed by the inclusion, and it is the least submodule through which f factors.
as-functor: Functor Arr(Mod_R)->Arr(Mod_R) onto monomorphisms, f|->(im f->N); left adjoint of the inclusion of monomorphisms.
why: none
origin: derived 001.image ; the set image is closed under the operations
compute: generators of M map to generators of im f; membership y in im f is a linear system.
engines: Oscar: image (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl) ; AbstractAlgebra: image (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/ModuleHomomorphism.jl) ; Macaulay2: image (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/image-doc.m2) ; QPA: ImageInclusion, ImageProjectionInclusion (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Sage: image over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_morphism.py) ; SymPy: image (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/homomorphisms.py)
formal: mathlib ModuleCat.imageIsoRange
needs: 025.linear-map 001.image
test: im(4:Z/6->Z/6)=2Z/6. not: im(gf)=im(g) for all f,g.
from: api:025-A08 leaf:025-r08 ; Mathlib Algebra/Category/ModuleCat/Images.lean

### 025.cokernel
kind: universal
statement: coker(f)=N/im(f) with q:N->coker f. Every h:N->T with hf=0 factors uniquely through q.
as-functor: Functor Arr(Mod_R)->Mod_R, left adjoint of T|->(0->T). It is right exact.
why: none
origin: derived 025.quotient 025.image
compute: N finitely generated, M with a finite generating set: append the images of generators to the relations of N. Always possible, no ELA hypothesis; only equality in the result needs one.
engines: Oscar: cokernel (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; CAP: CokernelObject, CokernelColift (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Macaulay2: cokernel (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/cokernel-doc.m2) ; QPA: CoKernelProjection (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Sage: cokernel_projection (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/morphism.py)
formal: mathlib ModuleCat.cokernelIsColimit
needs: 025.quotient 025.image
test: coker(diag(2,3):Z^2->Z^2)=Z/6. not: coker(f)=0 implies f injective.
from: api:025-A21 leaf:025-r21 ; Mathlib Algebra/Category/ModuleCat/Kernels.lean

### 025.coimage-image
kind: comparison
statement: coim(f)=M/ker(f) and the induced map M/ker(f)->im(f), x+ker f|->f(x), is an isomorphism (first isomorphism theorem). For surjective f, M/ker f=N.
as-functor: Natural isomorphism between functors Arr(Mod_R)->Mod_R; this is the axiom making an additive category with kernels and cokernels abelian.
why: none
origin: derived 025.kernel 025.quotient 025.image
compute: forward total; the inverse solves f(x)=y.
engines: Macaulay2: coimage (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/coimage-doc.m2) ; CAP: CoimageObject (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib LinearMap.quotKerEquivRange
needs: 025.kernel 025.quotient 025.image
test: Z/ker(Z->Z/6)=Z/6. not: M=ker f+im f for every endomorphism f (2 on Z/4: both are 2Z/4).
from: api:025-A08 leaf:025-r08 ; Mathlib, the declaration under formal

### 025.coequalizer
kind: universal
statement: For f,g:M->N, Coeq(f,g)=N/im(f-g).
as-functor: Colimit functor on parallel pairs of Mod_R.
why: none
origin: derived 025.cokernel ; the cokernel of f-g
compute: as 025.cokernel.
engines: CAP: Coequalizer (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi)
formal: mathlib ModuleCat.cokernelIsColimit
needs: 025.cokernel 025.hom-group
test: Coeq(id,-id on Z)=Z/2. not: U sends it to the coequalizer of the underlying sets, which identifies only x with -x.
from: ; Mathlib, the declaration under formal

### 025.pullback
kind: universal
statement: For f:M->P, g:N->P, M x_P N={(x,y): f(x)=g(y)} with its two projections. ker of the projection to N is ker f; if f is onto, so is the projection to N.
as-functor: Limit functor on cospans; U creates it.
why: none
origin: derived 025.product 025.equalizer
compute: M,N,P finitely presented over an ELA ring: kernel of (f,-g).
engines: CAP: FiberProduct (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; QPA: PullBack (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib CategoryTheory.IsPullback (the universal property) ; new for the explicit module, the kernel and the surjectivity statement
needs: 025.product 025.equalizer
test: Z x_{Z/2} Z={(a,b): a=b mod 2}, of index 2 in Z^2. not: the pullback of injections is always 0.
from: ; Mathlib LinearAlgebra/Goursat.lean

### 025.pushout
kind: universal
statement: For f:P->M, g:P->N, M +_P N=(M+N)/{(f(p),-g(p))}. If f is injective, so is N->M+_P N; its cokernel is coker f.
as-functor: Colimit functor on spans.
why: none
origin: derived 025.biproduct 025.cokernel
compute: M,N finitely presented and P finitely generated: a finite presentation, always.
engines: CAP: Pushout (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; QPA: PushOut (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib CategoryTheory.IsPushout (the universal property) ; new for the explicit module, the injectivity statement and the cokernel
needs: 025.biproduct 025.cokernel
test: The pushout of Z<-2-Z-3->Z is Z. not: U sends pushouts of modules to pushouts of sets.
from: ; Mathlib, the declaration under formal

### 025.limit
kind: universal
statement: For any small diagram D:J->Mod_R, lim D={(x_j) in prod_j D(j): D(a)(x_i)=x_j for all a:i->j}.
as-functor: Right adjoint of the diagonal Mod_R->[J,Mod_R]; U and V create it. It is left exact.
why: J small: Mod_R has no products over a proper class of nonzero modules (a truth about size, not finiteness).
origin: derived 025.product 025.equalizer
compute: J finite: iterated kernels over an ELA ring. J=N^op: elements are computable compatible sequences, zero test co-semidecidable.
engines: none
formal: mathlib ModuleCat.hasLimits
needs: 025.product 025.equalizer
test: lim(...->Z/p^2->Z/p)=Z_p. not: lim of surjections between nonzero finitely generated modules is finitely generated over R.
from: api:025-A18 leaf:025-r18 ; Mathlib Algebra/Category/ModuleCat/Limits.lean

### 025.colimit
kind: universal
statement: For any small diagram D, colim D=(sum_j D(j))/<k_j D(a)(x)-k_i(x) : a:i->j, x in D(i)>.
as-functor: Left adjoint of the diagonal Mod_R->[J,Mod_R]; V creates it, U does not. It is right exact.
why: none
origin: derived 025.direct-sum 025.cokernel
compute: J finite, all D(j) finitely presented: a finite presentation. For infinite J a presentation, with equality semidecidable.
engines: none
formal: mathlib ModuleCat.hasColimitsOfSize
needs: 025.direct-sum 025.cokernel
test: colim of Z-2->Z-2->... is Z[1/2]. not: colimits commute with finite limits (coequalizers do not commute with kernels).
from: api:025-A18 leaf:025-r18 ; Mathlib Algebra/Category/ModuleCat/Colimits.lean

### 025.filtered-colimit
kind: universal
statement: If J is filtered, U(colim D)=colim U(D): elements are classes [j,x], and [i,x]=[j,y] iff the images agree in some D(k). Filtered colimits are exact.
as-functor: Exact functor [J,Mod_R]->Mod_R for filtered J; U creates it.
why: Filteredness (truth): the coequalizer of the maps 0,2:Z->Z is not filtered, and coequalizers do not preserve injections.
origin: native
compute: an element is a pair (j,x). x=0 is semidecidable by searching k; decidable when the transition maps are injective and equality in each D(j) is.
engines: none
formal: mathlib ModuleCat.FilteredColimits.colimitCoconeIsColimit, ModuleCat.FilteredColimits.forget_preservesFilteredColimits, CategoryTheory.AB5 (exactness, an instance on module categories)
needs: 025.colimit 001.colimit 025.exact-sequence
test: Q=colim over n under divisibility of (1/n)Z, and colim(Z/2-0->Z/2-0->...)=0. not: a filtered colimit of nonzero modules is nonzero.
from: ; Mathlib Algebra/Category/ModuleCat/FilteredColimits.lean, Algebra/Colimit/Module.lean

### 025.module-is-colimit-of-finitely-presented
kind: theorem
statement: Every module is the directed union of its finitely generated submodules, and a filtered colimit of finitely presented modules. M is flat iff it is a filtered colimit of finitely generated free modules.
as-functor: Mod_R is locally finitely presented; it is the ind-completion of finitely-presented-modules-r.
why: No condition on M. The finiteness is that of the building blocks: each element and each relation involves finitely many terms.
origin: native
compute: an enumeration of generators and relations of M gives an explicit sequence of finite presentations with colimit M.
engines: none
formal: mathlib Module.fgSystem.equiv (the directed union of the finitely generated submodules), Module.Flat.iff_forall_exists_factorization (commutative R; the factorization criterion of Lazard's theorem) ; new for the colimit of finitely presented modules and for the colimit form of Lazard's theorem
needs: 025.filtered-colimit 025.canonical-presentation 025.is-flat
test: Q/Z is the union of the groups (1/n!)Z/Z. not: every module is a directed union of finitely presented submodules (R/(x_1,x_2,...) for R=K[x_1,x_2,...] is cyclic and not finitely presented).
from: ; Mathlib Algebra/Category/ModuleCat/FilteredColimits.lean

### 025.inverse-limit-derived
kind: functor
statement: For a tower ...->M_2->M_1 with maps t_n, lim and lim^1 are the kernel and cokernel of prod M_n->prod M_n, (x_n)|->(x_n-t_{n+1}(x_{n+1})). A short exact sequence of towers gives an exact six-term sequence 0->lim'->lim->lim''->lim^1'->lim^1->lim^1''->0. lim^1=0 for Mittag-Leffler towers.
as-functor: Right derived functors of lim:[N^op,Mod_R]->Mod_R; lim^n=0 for n>=2.
why: Index N (truth): over larger directed sets higher lim^n can be nonzero.
origin: native
compute: lim^1=0 is certified by a Mittag-Leffler bound supplied as data; otherwise it is not computable from the tower.
engines: none
formal: new from 025.snake-lemma ; mathlib CategoryTheory.Functor.IsMittagLeffler (the condition for towers of sets)
needs: 025.limit 025.kernel 025.cokernel 025.snake-lemma
test: For ...-p->Z-p->Z, lim=0 and lim^1=Z_p/Z. not: lim is exact on towers.
from: ; Mathlib

### 025.is-abelian-category
kind: theorem
statement: Mod_R is abelian: additive, with kernels and cokernels, and every mono is the kernel of its cokernel, every epi the cokernel of its kernel.
as-functor: Statement about the category Mod_R; V:Mod_R->Ab is exact and faithful.
why: none
origin: derived 025.biproduct 025.coimage-image
compute: total.
engines: CAP: IsAbelianCategory for finitely presented modules over an ELA ring (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap)
formal: mathlib ModuleCat.abelian
needs: 025.biproduct 025.coimage-image 025.kernel 025.cokernel
test: 2:Z->Z is the kernel of Z->Z/2. not: every mono splits.
from: ; Mathlib Algebra/Category/ModuleCat/Abelian.lean

### 025.is-grothendieck-category
kind: theorem
statement: Mod_R has all coproducts, exact filtered colimits (AB5), exact products (AB4*), and the generator R; so it is a Grothendieck category with a finitely generated projective generator. Conversely an abelian category with coproducts and a small projective generator P is equivalent to Mod_S for S=End(P)^op.
as-functor: Statement about Mod_R; the converse is Morita theory (025.morita-equivalence).
why: Small P in the converse (truth): Hom(R^(N),-) does not commute with direct sums, so for P=R^(N) it is not an equivalence.
origin: native
compute: not a computation.
engines: none
formal: mathlib CategoryTheory.IsGrothendieckAbelian, CategoryTheory.AB5, CategoryTheory.AB4Star (instances on module categories in Mathlib/Algebra/Category/ModuleCat/AB.lean), ModuleCat.isSeparator ; new for the converse (Gabriel–Mitchell)
needs: 025.is-abelian-category 025.filtered-colimit 025.regular 025.generator
test: Products of exact sequences of modules are exact. not: cofiltered limits in Mod_R are exact (AB5* fails, see 025.inverse-limit-derived).
from: ; Mathlib Algebra/Category/ModuleCat/AB.lean

### 025.generator
kind: method
statement: P is a generator iff Hom(P,-) is faithful iff every M is a quotient of some P^(I) iff R is a direct summand of P^n for some n iff the trace of P in R is R. E is a cogenerator iff Hom(-,E) is faithful iff every M embeds in some E^I; Hom_Z(R,Q/Z) is an injective cogenerator.
as-functor: Predicates on Mod_R invariant under isomorphism and Morita equivalence.
why: No finiteness is needed. Choice is used for the injectivity of Q/Z and Hom_Z(R,Q/Z) (Baer's criterion).
origin: native
compute: for P finitely presented over a commutative ELA ring: test 1 in the trace ideal.
engines: QPA: TraceOfModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd)
formal: mathlib CategoryTheory.IsSeparator, CategoryTheory.isSeparator_iff_faithful_coyoneda_obj, CategoryTheory.isSeparator_iff_epi, CategoryTheory.IsCoseparator, ModuleCat.enoughInjectives ; new for the summand and trace criteria and for the cogenerator Hom_ℤ(R,ℚ/ℤ)
needs: 025.hom-group 025.trace-reject 025.character-module
test: R is a generator, and R^n for n>=1. not: Q is a generator of Mod_Z.
from: ; Mathlib Algebra/Category/ModuleCat/AB.lean

### 025.exact-sequence
kind: method
statement: L-f->M-g->N is exact at M iff im f=ker g, that is gf=0 and every x with g(x)=0 is some f(y). A sequence is exact if it is so at each inner term; 0->L->M->N->0 exact is a short exact sequence.
as-functor: Predicate on composable pairs of arrows, invariant under isomorphism; preserved and reflected by V.
why: none
origin: derived 025.image 025.kernel ; equality of two submodules
compute: finitely presented modules over an ELA ring: gf=0 and generators of ker g lie in im f.
engines: Macaulay2: isExact, isShortExactSequence (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes) ; Sage: homology (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/morphism.py)
formal: mathlib Function.Exact
needs: 025.image 025.kernel
test: 0->Z-2->Z->Z/2->0 is exact. not: gf=0 implies exactness (Z-4->Z->Z/2).
from: ; Mathlib Algebra/Exact/Basic.lean

### 025.homology
kind: functor
statement: For L-f->M-g->N with gf=0, H=ker g/im f. A map of such complexes induces a map of H.
as-functor: Functor from short complexes of Mod_R to Mod_R (short-complexes-modules-r); zero iff exact at M.
why: none
origin: derived 025.kernel 025.image 025.quotient
compute: generators and relations over an ELA ring.
engines: Oscar: homology (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/HomologicalAlgebra.jl) ; Singular: homology (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; CAP: HomologyObject (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Macaulay2: homology (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/homology-doc.m2) ; Sage: homology (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/morphism.py)
formal: mathlib CategoryTheory.ShortComplex.homology
needs: 025.kernel 025.image 025.quotient
test: H(Z-4->Z->Z/2)=2Z/4Z. not: homology commutes with tensor products for all M (0->Z-2->Z tensored with Z/2).
from: ; Mathlib Algebra/Homology/ShortComplex/ModuleCat.lean

### 025.split-sequence
kind: method
statement: For 0->L-i->M-p->N->0 exact, equivalent: p has a section, i has a retraction, M=im(i)+C for some complement C, the sequence is isomorphic to 0->L->L+N->N->0 under and over the identities. The set of sections, if nonempty, is a torsor under Hom(N,L).
as-functor: Predicate on short exact sequences; the sections form a functor to sets on isomorphisms.
why: none
origin: native
compute: solve p s=id_N: a linear system for finitely presented modules over a commutative ELA ring, or over a finite-dimensional algebra.
engines: QPA: IsSplitEpimorphism, IsSplitMonomorphism (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; CAP: IsSplitEpimorphism (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Magma: HasComplement (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Sage: split (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/morphism.py)
formal: mathlib Function.Exact.split_tfae
needs: 025.exact-sequence 025.biproduct 025.hom-group
test: 0->Z->Z^2->Z->0 splits. not: 0->Z/2->Z/4->Z/2->0 splits.
from: ; Mathlib Algebra/Exact/Basic.lean

### 025.five-lemma
kind: theorem
statement: For a commutative diagram with exact rows A1->...->A5, B1->...->B5 and vertical f1..f5: f1 epi and f2,f4 mono imply f3 mono; f5 mono and f2,f4 epi imply f3 epi. So f1 epi, f2,f4 iso, f5 mono imply f3 iso.
as-functor: Statement about maps of exact sequences.
why: none
origin: native
compute: the inverse of f3 is found by lifting, not from the lemma.
engines: none
formal: mathlib LinearMap.bijective_of_surjective_of_bijective_of_bijective_of_injective, LinearMap.injective_of_surjective_of_injective_of_injective, LinearMap.surjective_of_surjective_of_surjective_of_injective (commutative R), CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono (any abelian category, so any R)
needs: 025.exact-sequence 025.is-isomorphism
test: For a map of short exact sequences, f',f'' iso implies f iso. not: f',f'' iso without a middle map implies the middle modules are isomorphic (Z/4 and Z/2+Z/2).
from: ; Mathlib Algebra/FiveLemma.lean

### 025.nine-lemma
kind: theorem
statement: In a commutative 3x3 diagram with short exact columns: if two of the rows are short exact, and, when they are the two outer rows, the middle row has composite 0, then the third row is short exact.
as-functor: Statement about double complexes of size 3x3.
why: The composite condition (truth): with top row 0->0->K->K->0 and bottom row 0->K->K->0->0, the middle row K->K^2->K may be x|->(x,x), (a,c)|->a, with composite 1.
origin: derived 025.long-exact-homology
compute: total.
engines: none
formal: new from 025.long-exact-homology applied to the rows as complexes
needs: 025.long-exact-homology
test: For N'<=N<=M, exactness gives (M/N')/(N/N')=M/N. not: exact outer rows alone force the middle row to be a complex.
from: ; Mathlib CategoryTheory/Abelian

### 025.snake-lemma
kind: theorem
statement: For a map (a,b,c) from L->M->N->0 exact to 0->L'->M'->N' exact there is an exact sequence ker a->ker b->ker c-d->coker a->coker b->coker c, with d(z)=[y'] where b(y) is the image of y', and y maps to z. If L->M is mono, so is ker a->ker b; if M'->N' is epi, so is coker b->coker c.
as-functor: d is natural in the diagram: a natural transformation between functors on the category of such diagrams.
why: none
origin: native
compute: d: lift z, apply b, lift back; ELA ring for finitely presented modules.
engines: Macaulay2: connectingMap (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes)
formal: mathlib CategoryTheory.ShortComplex.SnakeInput.snake_lemma
needs: 025.exact-sequence 025.kernel 025.cokernel
test: For multiplication by 2 on 0->Z-2->Z->Z/2->0, d:Z/2->Z/2 is an isomorphism. not: ker a->ker b->ker c->0 is always exact.
from: ; Mathlib Algebra/Module/SnakeLemma.lean

### 025.long-exact-homology
kind: theorem
statement: A short exact sequence 0->C'->C->C''->0 of chain complexes of modules gives a long exact sequence ...->H_n(C')->H_n(C)->H_n(C'')-d->H_{n-1}(C')->..., natural in the sequence.
as-functor: Functor from short exact sequences of complexes to exact sequences.
why: none
origin: derived 025.snake-lemma 025.homology
compute: each term and d over an ELA ring for complexes of finitely presented modules, in any finite range of degrees.
engines: Macaulay2: longExactSequence, connectingMap (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes)
formal: mathlib CategoryTheory.ShortComplex.ShortExact.homology_exact₁, CategoryTheory.ShortComplex.ShortExact.homology_exact₂, CategoryTheory.ShortComplex.ShortExact.homology_exact₃, HomologicalComplex.HomologySequence.δ_naturality
needs: 025.snake-lemma 025.homology
test: If two of C',C,C'' are exact, so is the third. not: H_n(C) is isomorphic to H_n(C')+H_n(C'').
from: ; Mathlib Algebra/Homology/HomologySequence.lean

### 025.solution-fibre
kind: method
statement: For f:M->N and y in U(N), the fibre Sol(f,y)={x: f(x)=y}. It is empty or a torsor under ker f: x,x' in Sol iff x-x' in ker f and one of them is.
as-functor: Pullback of U(f) along y:1->U(N): a functor from the elements category of the target functor on Arr(Mod_R) to Sets.
why: none
origin: derived 001.pullback 025.forget-to-sets
compute: M,N finitely presented over an ELA ring: either a certificate that y is not in im f, or one solution and generators of ker f.
engines: Oscar: preimage, represents_element (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl) ; CAP: Lift, IsLiftable (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Singular: lift ; Sage: solve (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/morphism.py)
formal: mathlib LinearMap.sub_mem_ker_iff
needs: 025.forget-to-sets 025.kernel 001.pullback
test: 2x=4 in Z/6 has solution set {2,5}. not: the solution set of 2x=1 in Z/6 is nonempty.
from: api:025-A16 leaf:025-r16 api:025-A19 leaf:025-r19 ; survey 5.7

### 025.solve-or-refute
kind: decision
statement: Given f and y decide whether Sol(f,y) is empty. y is not in im f iff some linear h:N->E into an injective cogenerator E has hf=0 and h(y)≠0. With E replaced by R such a witness can be missing: every functional on Z killing 2Z is 0, and 1 is not in 2Z.
as-functor: Characteristic function of im f in N, an element of 2^{U(N)}; functor on isomorphisms of (f,y).
why: Computability only: over a computable ring without decidable ideal membership the question 1 in (a_1,...,a_n) is undecidable.
origin: native
compute: membership in a finitely generated submodule of a finitely presented module over an ELA ring.
engines: Oscar: represents_element, in (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; AbstractAlgebra: preimage (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/ModuleHomomorphism.jl) ; SymPy: contains (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py)
formal: new decidability structure for LinearMap.range
needs: 025.solution-fibre 025.image
test: (1,1) is not in the span of (2,0),(0,2) in Z^2. not: a system over Z solvable over Q is solvable over Z.
from: api:025-A19 leaf:025-r19 ; standard theory

### 025.choose-solution
kind: method
statement: A chosen solution x in Sol(f,y) for given f and y with y in im f. The choice is extra data: a section of M->im f as a function of sets, not a linear map and not natural in (f,y).
as-functor: A function (of sets) s:U(im f)->U(M) with f s=id; no functoriality is claimed beyond identity morphisms, and equal inputs give equal output for a fixed algorithm.
why: y in im f: otherwise Sol(f,y) is empty. One solution for one y needs no choice axiom; a section for all y at once is the axiom of choice for the fibres of f.
origin: native
compute: the reduced solution against a fixed Groebner or Hermite basis is deterministic.
engines: Oscar: preimage (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl) ; CAP: Lift (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; SymPy: in_terms_of_generators (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py)
formal: mathlib Function.surjInv
needs: 025.solution-fibre
test: For f=(2,3):Z^2->Z and y=1, (-1,1) and (2,-1) are both solutions. not: a choice of solutions can always be made linear (Z->Z/2).
from: api:025-A16 leaf:025-r16 api:025-A19 leaf:025-r19 ; Mathlib, the declaration under formal

### 025.free
kind: universal
statement: For a set X of any cardinality, R^(X) is the set of functions X->R of finite support with pointwise operations, and u:X->U(R^(X)) sends x to the function e_x with value 1 at x and 0 elsewhere.
as-functor: Functor F:Sets->Mod_R; F(a)(c)(y)=sum_{a(x)=y} c(x).
why: Finite support is forced by the universal property (025.direct-sum).
origin: native
compute: total for X with decidable equality and computable R; elements are finite lists of pairs with nonzero coefficients when equality in R is decidable.
engines: Oscar: FreeMod, free_module (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; AbstractAlgebra: free_module (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Module.jl) ; SymPy: free_module (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py) ; Sage: CombinatorialFreeModule (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/free_module.py) ; Macaulay2: R^n
formal: mathlib ModuleCat.free
needs: 025.regular 001.finitely-supported-functions
test: F(N)=R[x] as a module by e_n|->x^n. not: F(X)=R^X for infinite X.
from: op:algebra_functor:AlgebraFunctor.base_ring op:algebra_functor:GroupAlgebraFunctor.group cat:finite_sets:FiniteSets.Algebras op:finite_sets:FiniteSets.Algebras.extra_super_categories cat:sets_cat:Sets.Algebras cat:sets_cat:Sets.Algebras.ParentMethods op:sets_cat:Sets.Algebras.extra_super_categories op:sets_cat:Sets.ParentMethods.algebra op:sets_cat:Sets.SubcategoryMethods.Algebras con:Algebras m:modules:gen m:modules:gens api:025-A01 leaf:025-r01 api:025-A10 leaf:025-r10 ; Mathlib Algebra/Category/ModuleCat/Adjunctions.lean

### 025.free-forgetful-adjunction
kind: universal
statement: Every function a:X->U(M) extends to a unique linear map a#:R^(X)->M, a#(c)=sum c(x)a(x); a|->a# is inverse to f|->U(f)u_X.
as-functor: Adjunction F -| U, unit u_X:x|->e_x, counit R^(U M)->M, sum c_m e_m|->sum c_m m. U is monadic.
why: none
origin: native
compute: total for computable R and M.
engines: Oscar: hom(F,M,images) (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/FreeModuleHom.jl) ; SymPy: homomorphism ; CAP: CoverByFreeModule (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap) for a finite generating set
formal: mathlib ModuleCat.adj
needs: 025.free 025.forget-to-sets
test: Q[x]->Q[x], x^n|->n x^{n-1}, is the extension of a function N->U(Q[x]). not: every function U(M)->U(N) is the restriction of a linear map M->N.
from: m:modules:lift m:modules:free_cover api:025-A10 leaf:025-r10 api:025-A18 leaf:025-r18 ; Mathlib Algebra/Category/ModuleCat/Adjunctions.lean

### 025.free-underlying-cell
kind: cell
statement: U(R^(X)) = {c:X->U(R) of finite support} as sets, c|->c, natural in X.
as-functor: Invertible 2-cell from U F to the functor X|->001.finitely-supported-functions(X; U(R),0) from Sets to Sets.
why: Finite support is part of the free module (025.direct-sum); X and R may be infinite.
origin: native
compute: total.
engines: none
formal: new, from mathlib ModuleCat.free
needs: 025.free 025.forget-to-sets 001.finitely-supported-functions
test: An enumeration of Z and of X gives one of U(Z^(X)) through this cell, with no reference to modules. not: U(Z^(N)) is uncountable.
from: api:025-A10 leaf:025-r10 ; enumeration of ℤⁿ

### 025.free-to-functions
kind: comparison
statement: Let X be a set and M a module. M^X=prod_X M is the module of all functions X->U(M), with X|->M^X contravariant. The inclusion R^(X)->R^X is the case M_i=R of 025.sum-to-product; it is an isomorphism iff X is finite or R=0. For arbitrary X, (R^(X))^*=(R_R)^X.
as-functor: M^(-):Sets^op->Mod_R; the comparison is natural for functions with finite fibres only, since F(a) sums over fibres.
why: Finite fibres (truth): for N->1 the sum of (1,1,1,...) has no value.
origin: native
compute: function evaluation is total; membership of a computable function in R^(X) is not decidable.
engines: none
formal: mathlib Finsupp.linearEquivFunOnFinite
needs: 025.free 025.product 025.sum-to-product
test: R[[x]] is R^N and R[x] is R^(N) as modules. not: R[[x]] is generated by the powers x^n.
from: api:025-A10 leaf:025-r10 ; Mathlib, the declaration under formal

### 025.free-coproduct
kind: comparison
statement: R^(X+Y)=R^(X)+R^(Y), and R^(disjoint union of X_i)=sum_i R^(X_i) for any family; R^(empty)=0; R^(1)=R.
as-functor: F preserves all colimits, being a left adjoint.
why: none
origin: derived 025.free-forgetful-adjunction 001.coproduct
compute: total: relabelling of indices.
engines: none
formal: mathlib Finsupp.sumFinsuppLEquivProdFinsupp
needs: 025.free-forgetful-adjunction 025.direct-sum 001.coproduct
test: R^(2)=R+R. not: R^(X x Y)=R^(X)+R^(Y).
from: api:025-A10 leaf:025-r10 ; Mathlib LinearAlgebra/Finsupp/SumProd.lean

### 025.is-linearly-independent
kind: method
statement: A family a:X->U(M) is independent iff a#:R^(X)->M is injective, i.e. sum c(x)a(x)=0 with c of finite support forces c=0. A subset is independent iff its inclusion family is.
as-functor: Subset of M^X, natural in X for injections and in M for injective maps.
why: Relations are finite sums because only those exist in a module; the family X may be infinite.
origin: derived 025.free-forgetful-adjunction 025.is-injective
compute: X finite: compute ker a# over an ELA ring. X infinite: dependence is semidecidable.
engines: Oscar: syzygy_module (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; SymPy: syzygy_module (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py)
formal: mathlib LinearIndependent
needs: 025.free-forgetful-adjunction 025.is-injective
test: {1,x,x^2,...} is independent in Q[x]. not: the one-element family 2 is independent in Z/4 over Z.
from: ; Mathlib LinearAlgebra/LinearIndependent/Defs.lean

### 025.is-generating-family
kind: method
statement: A family a:X->U(M) generates M iff a# is surjective iff the only submodule containing all a(x) is M.
as-functor: Subset of M^X, stable under enlarging X and under surjections of M.
why: none
origin: derived 025.free-forgetful-adjunction 025.is-surjective
compute: M finitely generated and X finite, ELA ring: membership of the given generators in span(a).
engines: Oscar: represents_element (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; SymPy: contains (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py)
formal: mathlib Submodule.span
needs: 025.free-forgetful-adjunction 025.is-surjective 028.span
test: {2,3} generates Z. not: {2,3} contains a one-element generating set of Z.
from: m:modules:cover ; Mathlib LinearAlgebra/Span/Basic.lean

### 025.lattice-of-submodules
kind: functor
statement: Sub(M), the poset of submodules ordered by inclusion, is a complete modular lattice; f:M->N induces f:Sub(M)->Sub(N) left adjoint to f^{-1}. All submodule operations are in 028.
as-functor: Functor Mod_R -> complete lattices and join-preserving maps, M|->Sub(M); contravariant with f^{-1}, which preserves meets.
why: none
origin: derived 028.lattice
compute: see 028.
engines: none
formal: mathlib Submodule.completeLattice, Submodule.instIsModularLattice, Submodule.gc_map_comap
needs: 028.lattice 028.map 028.comap
test: Sub(Z)=N ordered by reversed divisibility, with 0 for the zero submodule. not: Sub(M) is always distributive (K^2).
from: ; Mathlib Algebra/Module/Submodule/Lattice.lean

### 025.balanced-map
kind: constructor
statement: For M a right and N a left R-module and A an abelian group, a balanced map b:U(M)xU(N)->U(A) is additive in each variable with b(xr,y)=b(x,ry). For commutative R and W a module, b is bilinear if moreover b(rx,y)=r b(x,y).
as-functor: Bal(M,N;-):Ab->Sets is representable (025.tensor); contravariant in M and N.
why: For noncommutative R there is no useful notion of R-bilinear into a left module (truth): b(rx,y)=rb(x,y) and b(x,ry)=rb(x,y) force (rs-sr)b(x,y)=0.
origin: native
compute: the axioms are checked on generators of M,N,R when these are finite; otherwise proofs are inputs.
engines: none
formal: mathlib LinearMap.BilinMap (commutative R) ; new for balanced maps over a noncommutative ring
needs: 025.right-modules 025.linear-map
test: (a,b)|->ab mod 6 from Z/12 x Z to Z/6 is bilinear. not: a bilinear map is linear on M x N (b(2x,2y)=4b(x,y)).
from: api:001-A52 leaf:001-r52 ; Mathlib, the declaration under formal

### 025.tensor
kind: universal
statement: For M in Mod-R, N in Mod_R: the abelian group M tensor_R N with universal balanced map (x,y)|->x tensor y; it is Z^(U M x U N) modulo the relations of balance. If M is an (S,R)-bimodule and N an (R,T)-bimodule it is an (S,T)-bimodule. For commutative R it is an R-module.
as-functor: Mod_{R^op} x Mod_R -> Ab, preserving colimits in each variable; for commutative R, Mod_R x Mod_R -> Mod_R.
why: Commutativity (truth): for R=M_2(K), M=K^2 as rows, N=K^2 as columns, M tensor_R N=K has no unital R-action.
origin: native
compute: finite presentations of both sides give one (025.tensor-presentation). Equality of tensors is then a relation membership; for infinite presentations it is semidecidable.
engines: Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Tensor.jl) ; CAP: TensorProductOnObjects (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap) ; Magma: TensorProduct (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Singular: tensorMod (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; Macaulay2: ** ; GAP: TensorProductOfAlgebraModules (https://github.com/gap-system/gap/blob/master/lib/algrep.gd)
formal: mathlib TensorProduct (commutative R) ; new for a noncommutative ring and bimodules
needs: 025.balanced-map 025.from-generators-relations
test: Z/4 tensor Z/6=Z/2 and Q tensor Q/Z=0. not: x tensor y=0 implies x=0 or y=0.
from: cat:tensor:TensorProductFunctor op:tensor:TensorProductsCategory.TensorProducts op:tensor:TensorProductsCategory.base con:TensorProducts cat:modules:Modules.TensorProducts op:modules:Modules.ParentMethods.tensor_square op:modules:Modules.SubcategoryMethods.TensorProducts api:025-A13 leaf:025-r13 ; Mathlib, the declaration under formal

### 025.pure-tensors
kind: theorem
statement: Every element of M tensor_R N is a finite sum of pure tensors x tensor y. sum_i x_i tensor y_i=0 iff there are finitely many u_j in M and a_ji in R with x_i=sum_j u_j a_ji and sum_i a_ji y_i=0 for all j, provided (y_i) generates N; in general after adding zero terms.
as-functor: The map U(M) x U(N)->U(M tensor N) generates; it is not surjective in general.
why: Finite sums only, since tensors are elements of a group generated by pure tensors; (y_i) generating N is needed (truth): in Z/2 tensor Z/4 the element 1 tensor 2 is 0, and with y_1=2 alone every a with a·2=0 is even, so 1=sum u_j a_j has no solution in Z/2.
origin: native
compute: the vanishing criterion is a certificate that can be checked for computable R,M,N; searching for it is semidecidable.
engines: none
formal: mathlib TensorProduct.vanishesTrivially_iff_sum_tmul_eq_zero (commutative R) ; new for a noncommutative ring
needs: 025.tensor
test: In Q tensor Z/2, 1 tensor 1=(1/2) 2 tensor 1=(1/2) tensor 2=0. not: every element of K^2 tensor K^2 is a pure tensor.
from: cat:modules:Modules.TensorProducts.ParentMethods op:modules:Modules.TensorProducts.ParentMethods.tensor_factors ; Mathlib LinearAlgebra/TensorProduct/Vanishing.lean

### 025.tensor-map
kind: map
statement: For f:M->M' and g:N->N', f tensor g: x tensor y |-> f(x) tensor g(y), with (f'f) tensor (g'g)=(f' tensor g')(f tensor g) and id tensor id=id; additive in f and in g.
as-functor: The action on morphisms of the functor 025.tensor.
why: none
origin: derived 025.tensor ; the balanced map (x,y)|->f(x) tensor g(y)
compute: total on pure tensors.
engines: CAP: TensorProductOnMorphisms (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib TensorProduct.map (commutative R) ; new for a noncommutative ring
needs: 025.tensor
test: (2:Z->Z) tensor Z/2=0. not: f,g injective implies f tensor g injective.
from: api:025-A13 leaf:025-r13 ; Mathlib, the declaration under formal

### 025.tensor-hom-adjunction
kind: universal
statement: Hom_S(M tensor_R N,W)=Hom_R(N,Hom_S(M,W)) for an (S,R)-bimodule M, left R-module N, left S-module W, by h|->(y|->(x|->h(x tensor y))). For commutative R: Hom_R(M tensor N,W)=Hom_R(M,Hom_R(N,W)).
as-functor: Adjunction M tensor_R - -| Hom_S(M,-) between Mod_R and Mod_S, natural also in M. Unit y|->(x|->x tensor y); counit x tensor g|->g(x).
why: none
origin: native
compute: total in both directions.
engines: CAP: TensorProductToInternalHomLeftAdjunctMorphism, EvaluationMorphism (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap) ; Oscar: hom_tensor (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/HomologicalAlgebra.jl)
formal: mathlib TensorProduct.lift, TensorProduct.lift.equiv (commutative R) ; new for bimodules
needs: 025.tensor 025.hom-module 025.right-modules
test: Hom_Z(Z/m tensor Z/n,W)=elements of W killed by m and by n. not: Hom(M,-) is left adjoint to M tensor -.
from: api:025-A13 leaf:025-r13 api:025-A18 leaf:025-r18 ; Mathlib, the declaration under formal

### 025.tensor-monoidal
kind: universal
statement: For commutative R, tensor with unit R is a symmetric monoidal structure on Mod_R: (x tensor y) tensor z |-> x tensor (y tensor z), r tensor x|->rx, x tensor y|->y tensor x satisfy pentagon, triangle and hexagon; it is closed with internal Hom 025.hom-module. For any ring, (R,R)-bimodules are monoidal under tensor_R, not symmetric.
as-functor: Symmetric monoidal closed category (Mod_R,tensor,R).
why: Commutativity is needed for tensor to land in Mod_R and for symmetry (025.tensor).
origin: native
compute: total on pure tensors.
engines: CAP: AssociatorLeftToRight, LeftUnitor, Braiding (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib ModuleCat.monoidalCategory
needs: 025.tensor 025.tensor-hom-adjunction
test: M tensor R=M by x tensor r|->rx. not: the swap is the identity of K^2 tensor K^2.
from: op:modules:Modules.TensorProducts.ParentMethods.construction api:025-A13 leaf:025-r13 ; Mathlib Algebra/Category/ModuleCat/Monoidal/Basic.lean

### 025.tensor-direct-sum
kind: comparison
statement: (sum_i M_i) tensor N=sum_i (M_i tensor N) for any family; R^(X) tensor N=N^(X); for commutative R, R^(X) tensor R^(Y)=R^(X x Y), e_x tensor e_y|->e_(x,y).
as-functor: F:(Sets,x,1)->(Mod_R,tensor,R) is strong symmetric monoidal for commutative R.
why: none
origin: derived 025.tensor-hom-adjunction ; left adjoints preserve colimits
compute: total.
engines: none
formal: mathlib TensorProduct.directSumLeft (commutative R) ; new for a noncommutative ring
needs: 025.tensor-hom-adjunction 025.direct-sum 025.free 001.product
test: K[x] tensor_K K[y] has basis x^iy^j. not: (prod_i M_i) tensor N=prod_i(M_i tensor N) (M_i=Z/p^i, N=Q: left side nonzero).
from: ; Mathlib, the declaration under formal

### 025.tensor-right-exact
kind: theorem
statement: If M'->M->M''->0 is exact then so is M' tensor N->M tensor N->M'' tensor N->0. It is right exact in both variables; the failure of left exactness is Tor_1.
as-functor: M tensor_R - and - tensor_R N preserve cokernels.
why: none
origin: derived 025.tensor-hom-adjunction
compute: total.
engines: none
formal: mathlib rTensor_exact (commutative R) ; new for a noncommutative ring
needs: 025.tensor-hom-adjunction 025.exact-sequence
test: Z/2 tensor (Z-2->Z->Z/2->0) is Z/2-0->Z/2->Z/2->0. not: (0->Z-2->Z) tensor Z/2 is exact.
from: ; Mathlib, the declaration under formal

### 025.tensor-presentation
kind: comparison
statement: If M=<X|S> as right and N=<Y|T> as left module, then M tensor_R N is generated as abelian group by x r tensor y, and for commutative R it is the module <X x Y | s tensor y, x tensor t>. For a right ideal I, R/I tensor_R N=N/IN, with inverse of (r+I) tensor y|->ry+IN.
as-functor: Natural in maps of presentations.
why: Commutativity for the module form of the presentation (truth), as in 025.tensor.
origin: derived 025.tensor-right-exact 025.tensor-direct-sum
compute: finite presentations of sizes (|X|,|S|),(|Y|,|T|) give one of size (|X||Y|,|S||Y|+|X||T|), with no ELA hypothesis.
engines: Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Tensor.jl) ; CAP: TensorProductOnObjects (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap) ; Singular: tensorMod (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: mathlib TensorProduct.quotTensorEquivQuotSMul (R/I⊗N, commutative R) ; new for the presentation and for a noncommutative ring
needs: 025.tensor-right-exact 025.tensor-direct-sum 025.from-generators-relations
test: R/I tensor R/J=R/(I+J) for commutative R. not: M tensor N=0 implies M=0 or N=0 (Z/2 and Z/3).
from: api:025-A24 leaf:025-r24 ; Mathlib, the declaration under formal

### 025.hom-tensor-comparison
kind: comparison
statement: For an R-module M, M^*=Hom_R(M,R) is a right module and theta:M^* tensor_R N->Hom_R(M,N), phi tensor y|->(x|->phi(x)y) is natural. It is an isomorphism for all N iff M is finitely generated projective; also when N is flat and M finitely presented. Its image consists of the maps factoring through a finitely generated free module.
as-functor: Natural transformation (-)^* tensor_R (-) -> Hom_R(-,-) of functors Mod_R^op x Mod_R->Ab.
why: Both conditions on M (truth): for M=N=R^(N), id is not in the image; for M=N=Z/2 the source is 0 and the target Z/2.
origin: native
compute: total.
engines: QPA: HomFactoringThroughProjOverAlgebra computes the image (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib dualTensorHom, dualTensorHom_bijective, dualTensorHom_bijective_of_finite_left_projective_right (commutative R) ; new for noncommutative R, for the converse, for N flat with M finitely presented, and for the image
needs: 025.dual 025.tensor 025.hom-group
test: For M=R^n, theta sends sum e_i^* tensor e_i to id. not: theta is surjective for M=N=Z/2.
from: ; Mathlib LinearAlgebra/Contraction.lean

### 025.tensor-commutes-with-hom
kind: comparison
statement: For commutative R: Hom(M,N) tensor P->Hom(M,N tensor P) and Hom(M,N) tensor Hom(M',N')->Hom(M tensor M',N tensor N') are natural; the first is an isomorphism if P is finitely generated projective, or M is; or M finitely presented and P flat. The second if M and M' are finitely generated projective.
as-functor: Natural transformations between functors on Mod_R, contravariant in M,M'.
why: Hypotheses are of truth: for M=Z/2, N=Z, P=Z/2 the first map is 0->Z/2.
origin: native
compute: total.
engines: none
formal: mathlib TensorProduct.rTensorHomToHomRTensor, rTensorHomEquivHomRTensor, TensorProduct.homTensorHomMap, homTensorHomEquiv ; new for the first isomorphism with P finitely generated projective, or with M finitely presented and P flat
needs: 025.hom-tensor-comparison 025.tensor-monoidal 025.is-flat
test: Q tensor Hom_Z(Z/2+Z,Z)=Hom_Z(Z/2+Z,Q). not: Q tensor Hom_Z(Q,Q/Z)=Hom_Z(Q,Q tensor Q/Z), the right side is 0 and the left is not.
from: ; Mathlib, the declaration under formal

### 025.dual
kind: functor
statement: M^*=Hom_R(M,R), a right R-module by (phi r)(x)=phi(x)r; for commutative R a module over R.
as-functor: Mod_R^op->Mod_{R^op}, M|->M^*, f|->f^*. (sum M_i)^*=prod M_i^*. It is left exact.
why: none; no finiteness is needed for the definition.
origin: derived 025.hom-module 025.regular
compute: M finitely presented over an ELA ring: M^*=ker(d^T) by 025.hom-from-presentation.
engines: Oscar: dual (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Hom_and_ext.jl) ; QPA: StarOfModule (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Magma: Dual (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; GAP: MTX.DualModule for the K-dual (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Macaulay2: dual ; CAP: DualOnObjects (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib Module.Dual
needs: 025.hom-module 025.regular
test: (Z^(N))^*=Z^N and Q^*=0 over Z. not: M^* is isomorphic to M for every finitely generated M (Z/2).
from: con:DualObjects cat:vector_spaces:VectorSpaces.DualObjects op:modules:Modules.SubcategoryMethods.DualObjects api:025-A13 leaf:025-r13 api:025-A17 leaf:025-r17 ; Mathlib, the declaration under formal

### 025.dual-map
kind: map
statement: f:M->N gives f^*:N^*->M^*, psi|->psi f, with (gf)^*=f^*g^*. ker(f^*)=(coker f)^*. If f is onto, f^* is injective.
as-functor: Action on morphisms of 025.dual.
why: none
origin: derived 025.natural-pairing 025.dual
compute: total.
engines: QPA: StarOfModuleHomomorphism (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; CAP: DualOnMorphisms (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib LinearMap.dualMap (commutative R) ; new for a noncommutative ring
needs: 025.natural-pairing 025.dual
test: For f=n:Z->Z, f^*=n. not: f injective implies f^* onto (n:Z->Z, n>1).
from: api:025-A13 leaf:025-r13 ; Mathlib, the declaration under formal

### 025.evaluation-pairing
kind: map
statement: ev:M x M^*->R, (x,phi)|->phi(x). For any R it gives a map M tensor_Z M^*->R of (R,R)-bimodules and a map M^* tensor_R M->R/[R,R], phi tensor x|->phi(x), where [R,R] is the additive group generated by commutators. For commutative R the latter is a linear map M^* tensor_R M->R.
as-functor: Dinatural in M: phi(f(x))=(f^*phi)(x).
why: Commutativity (truth): phi(rx)=r phi(x) while (phi r)(x)=phi(x)r, so phi tensor x|->phi(x) is balanced only modulo commutators.
origin: derived 025.apply 025.dual
compute: total.
engines: CAP: EvaluationForDual (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib contractLeft (commutative R) ; new for a noncommutative ring and R/[R,R]
needs: 025.apply 025.dual 025.tensor
test: On R^n, ev(e_i,e_j^*)=delta_ij. not: ev(x,phi)=0 for all phi implies x=0 (Z/2 over Z).
from: api:025-A13 leaf:025-r13 ; Mathlib, the declaration under formal

### 025.double-dual
kind: comparison
statement: eta_M:M->M^**, x|->(phi|->phi(x)), is natural and linear. ker(eta_M) is the set of x killed by every phi. For M^* one has (eta_M)^* eta_{M^*}=id, so M^* is a direct summand of M^***.
as-functor: Natural transformation id->(-)^**; the unit of the contravariant adjunction between Mod_R and Mod_{R^op} given by duals.
why: none
origin: native
compute: M finitely presented over an ELA ring: explicit map.
engines: Oscar: double_dual (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Methods.jl) ; QPA: FromIdentityToDoubleStarHomomorphism (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; CAP: MorphismToBidual, FunctorDoubleDualLeft (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib Module.Dual.eval (commutative R) ; new for a noncommutative ring and the splitting of M^***
needs: 025.dual 025.evaluation-pairing
test: eta is an isomorphism for M=R^n. not: eta is an isomorphism for K^(N) over a field K.
from: api:025-A17 leaf:025-r17 ; Mathlib, the declaration under formal

### 025.reflexive
kind: method
statement: M is torsionless if eta_M is injective, equivalently if M embeds in some power R^X; M is reflexive if eta_M is bijective. Finitely generated projective modules are reflexive; every dual is torsionless.
as-functor: Predicates on Mod_R invariant under isomorphism.
why: none
origin: derived 025.double-dual 025.is-injective 025.is-isomorphism
compute: M finitely presented over an ELA ring: test ker and coker of eta. For finitely presented M, ker(eta) and coker(eta) are Ext^1(Tr M,R) and Ext^2(Tr M,R) for the transpose Tr M (finitely-presented-modules-r).
engines: QPA: FromIdentityToDoubleStarHomomorphism (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib Module.IsReflexive (commutative R) ; new for torsionless modules and a noncommutative ring
needs: 025.double-dual 025.is-injective 025.is-isomorphism
test: The ideal (x,y) of K[x,y] is torsionless and not reflexive, its double dual is K[x,y]. not: torsion-free implies torsionless for all modules (Q over Z).
from: ; Mathlib, the declaration under formal

### 025.character-module
kind: functor
statement: M^+=Hom_Z(M,Q/Z), a right R-module. M|->M^+ is exact and faithful: M=0 iff M^+=0, and a sequence is exact iff its character sequence is. (M tensor_R N)^+=Hom_R(N,M^+). M is flat iff M^+ is injective.
as-functor: Mod_R^op->Mod_{R^op}, exact, faithful.
why: No finiteness is needed. Exactness and faithfulness use that Q/Z is an injective cogenerator of Ab, which uses choice.
origin: native
compute: for finite M it is computable, of the same order; in general elements are functions, not finite data.
engines: none
formal: mathlib CharacterModule, CharacterModule.dual_injective_of_surjective, CharacterModule.dual_surjective_of_injective, CharacterModule.eq_zero_of_character_apply, CharacterModule.homEquiv, Module.Flat.iff_characterModule_injective (commutative R) ; new for noncommutative R and for reflection of exact sequences
needs: 025.tensor-hom-adjunction 025.exact-sequence 025.is-injective-module
test: (Z/n)^+=Z/n and Z^+=Q/Z. not: M^++=M for all M (M=Z: profinite completion).
from: ; Mathlib Algebra/Module/CharacterModule.lean

### 025.multilinear-map
kind: constructor
statement: Over commutative R and a finite index set I, a function m:prod_i U(M_i)->U(W) linear in each variable. It is symmetric if invariant under Sym(I) (all M_i=M), and alternating if it vanishes when two arguments are equal; alternating implies m(sigma x)=sgn(sigma)m(x).
as-functor: Mult((M_i);-):Mod_R->Sets, represented by the tensor product of the M_i.
why: I finite: an infinite product of scalars r_i has no meaning in R (truth). Alternating is not defined by the sign rule: in characteristic 2, (x,y)|->xy on K is sign-antisymmetric and m(1,1)=1.
origin: native
compute: total evaluation; axioms are checked on generators.
engines: none
formal: mathlib MultilinearMap, AlternatingMap, AlternatingMap.map_perm, SymmetricPower.tprod_equiv ; new for the type of symmetric multilinear maps
needs: 025.balanced-map
test: det is alternating on (K^n)^n. not: every bilinear b with b(x,y)=-b(y,x) is alternating (K=F_2).
from: ; Mathlib, the declaration under formal

### 025.tensor-power
kind: functor
statement: For commutative R and d>=0, T^d(M) is the d-fold tensor product, T^0(M)=R, T^1(M)=M; Hom(T^d M,W)=d-linear maps M^d->W. The symmetric group S_d acts by permuting factors.
as-functor: T^d:Mod_R->Mod_R, not additive for d≠1; T^d(M+N)=sum over words in M,N of length d. The target can be lifted to modules with S_d-action (084-group-modules).
why: Commutativity as in 025.tensor; d finite as in 025.multilinear-map.
origin: derived 025.tensor-monoidal
compute: from 025.tensor-presentation; size grows as |X|^d.
engines: Oscar: tensor_power (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Tensor.jl) ; Magma: TensorPower (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib TensorPower, PiTensorProduct.lift, PiTensorProduct.reindex
needs: 025.tensor-monoidal 025.multilinear-map
test: T^2(Z^2)=Z^4. not: T^2(f+g)=T^2(f)+T^2(g).
from: api:025-A27 leaf:025-r27 ; Mathlib, the declaration under formal

### 025.symmetric-power
kind: functor
statement: Sym^d(M)=T^d(M)/<sigma t-t>, the coinvariants of S_d; Hom(Sym^d M,W)=symmetric d-linear maps. Sym^0=R. For M=R^(X) it is free on multisets of size d in X.
as-functor: Mod_R->Mod_R; Sym^d(M+N)=sum_{i+j=d} Sym^i(M) tensor Sym^j(N). It commutes with base change and filtered colimits and preserves surjections. The sum over d is the free commutative algebra (035.free-commutative-algebra).
why: Commutativity as in 025.tensor.
origin: derived 025.tensor-power 025.quotient
compute: a presentation M=<X|S> gives Sym^d(M)=Sym^d(R^X)/<S Sym^{d-1}(R^X)>.
engines: Oscar: symmetric_power for modules ; Magma: SymmetricSquare (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; GAP: SymmetricPowerOfAlgebraModule (https://github.com/gap-system/gap/blob/master/lib/algrep.gd)
formal: mathlib SymmetricPower, SymmetricPower.tprod ; new for the universal property and the basis
needs: 025.tensor-power 025.quotient
test: Sym^2(Z/2)=Z/2 over Z. not: Sym^d preserves injections (for R=K[x,y]/(x,y)^2 and the inclusion (x,y)->R it kills xy≠0).
from: api:025-A17 leaf:025-r17 api:025-A27 leaf:025-r27 ; Mathlib, the declaration under formal

### 025.exterior-power
kind: functor
statement: Lambda^d(M)=T^d(M)/<tensors with two equal factors>; Hom(Lambda^d M,W)=alternating d-linear maps. Lambda^0=R, Lambda^1=M. For M=R^(X), X linearly ordered, it is free on d-element subsets of X. If M is generated by n elements then Lambda^d(M)=0 for d>n.
as-functor: Mod_R->Mod_R; Lambda^d(M+N)=sum_{i+j=d} Lambda^i(M) tensor Lambda^j(N); commutes with base change and filtered colimits, preserves surjections.
why: Commutativity as in 025.tensor. "Two equal factors" cannot be replaced by antisymmetry in characteristic 2.
origin: derived 025.tensor-power 025.quotient
compute: M=<X|S>: Lambda^d(R^X)/<s wedge Lambda^{d-1}(R^X)>.
engines: Oscar: exterior_power (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ExteriorPowers/SubQuo.jl) ; Macaulay2: exteriorPower ; Magma: ExteriorSquare (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; GAP: ExteriorPowerOfAlgebraModule (https://github.com/gap-system/gap/blob/master/lib/algrep.gd)
formal: mathlib exteriorPower.alternatingMapLinearEquiv, ModuleCat.exteriorPower.functor, Module.Basis.exteriorPower ; new for vanishing above the number of generators of a module that is not free
needs: 025.tensor-power 025.quotient
test: Lambda^2(Z/2+Z/4)=Z/2. not: Lambda^2(I)=0 for every ideal I of a domain (I=(x,y) in K[x,y]: Lambda^2(I)=K).
from: api:025-A17 leaf:025-r17 api:025-A27 leaf:025-r27 ; Mathlib, the declaration under formal

### 025.divided-power
kind: functor
statement: Gamma^d(M) is the degree d part of the divided power algebra: generated by products of symbols x^[i] with (rx)^[i]=r^i x^[i], (x+y)^[i]=sum x^[j]y^[i-j], x^[i]x^[j]=binom(i+j,i)x^[i+j], x^[0]=1. It represents homogeneous polynomial laws of degree d. For M=R^(X) it is free on multisets of size d.
as-functor: Mod_R->Mod_R; Gamma^d(M+N)=sum Gamma^i(M) tensor Gamma^j(N); commutes with base change.
why: Commutativity (truth) for the relations to make sense.
origin: native
compute: finite presentations give finite presentations: relations s^[i]·Gamma^{d-i}, 1<=i<=d.
engines: none
formal: mathlib DividedPowerAlgebra, DividedPowerAlgebra.lift ; lean-categories LeanCategories.Modules.DividedPowers.dividedPowerAlgebraFunctor ; new for the grading, for the representation of homogeneous polynomial laws and for the basis
needs: 025.quotient 025.multilinear-map
test: Gamma^2(Z/2)=Z/4 over Z. not: Gamma^2(Z/2)=Sym^2(Z/2).
from: api:025-A27 leaf:025-r27 ; lean-categories dividedPowerAlgebraFunctor

### 025.power-comparisons
kind: comparison
statement: Natural maps: Sym^d->Gamma^d, x_1...x_d|->x_1^[1]...x_d^[1]; Gamma^d->Sym^d, x^[d]|->x^d; T^d->Sym^d; T^d->Lambda^d; Lambda^d->T^d, x_1 wedge...|->sum sgn(sigma) x_sigma; Gamma^d->(T^d)^{S_d}, x^[d]|->x tensor...tensor x. Sym^d->Gamma^d->Sym^d is d!, and Lambda^d->T^d->Lambda^d is d!. Gamma^d(M)->(T^d M)^{S_d} is an isomorphism for flat M. If d! is invertible in R, Sym^d=Gamma^d and both powers are summands of T^d.
as-functor: Natural transformations between the functors Mod_R->Mod_R named.
why: Flatness (truth): for R=Z, M=Z/2, d=2, Gamma^2=Z/4 and T^2=Z/2. d! invertible: over F_2, Sym^2(K^2)->Gamma^2(K^2) sends x^2 to 2x^[2]=0.
origin: native
compute: total on generators.
engines: none
formal: mathlib exteriorPower.toTensorPower (Λ^d→T^d), exteriorPower.ιMulti, SymmetricPower.tprod ; new for Sym^d and Γ^d, for the composites with d! and for the isomorphism on flat modules
needs: 025.divided-power 025.symmetric-power 025.exterior-power 025.tensor-power
test: (xy)|->x^[1]y^[1] and x^2|->2x^[2]. not: Sym^d and Gamma^d agree over Z for free modules as functors.
from: api:025-A27 leaf:025-r27 ; standard theory

### 025.schur-functor
kind: functor
statement: For a partition lambda of d with columns of lengths l_1,..,l_k, S_lambda(M) is the image, for free M, of Lambda^{l_1}(M) tensor...tensor Lambda^{l_k}(M)->Sym^{lambda_1}(M) tensor..., (comultiply, regroup along rows, multiply); for general M it is the cokernel given by the Akin-Buchsbaum-Weyman relations. S_(d)=Sym^d, S_(1^d)=Lambda^d.
as-functor: Mod_R->Mod_R for commutative R; free on semistandard tableaux of shape lambda for M=R^(X), X linearly ordered.
why: Commutativity as in 025.tensor. Conventions differ between authors by transposition of lambda; the one here has S_(d)=Sym^d.
origin: native
compute: tableaux straightening for free M; for finitely presented M the relations are applied to the presentation.
engines: none
formal: new from 025.exterior-power and 025.symmetric-power
needs: 025.exterior-power 025.symmetric-power
test: rank S_(2,1)(R^2)=2 and rank S_(2,1)(R^3)=8. not: S_lambda(R^n) is nonzero for every lambda and every n>=1 (it is 0 when lambda has more than n rows).
from: ; standard theory

### 025.restriction-of-scalars
kind: functor
statement: For a ring map q:R->S and an S-module N, q^*N is the group N with r.y=q(r)y; on maps q^*g=g as a function.
as-functor: q^*:Mod_S->Mod_R, faithful, exact, conservative, preserving all limits and colimits. It is the pullback functor of the family R|->Mod_R (026).
why: none
origin: native
compute: total; a presentation of q^*N needs a presentation of S as R-module.
engines: Magma: Restriction (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; GAP: ModuleByRestriction (https://github.com/gap-system/gap/blob/master/lib/algrep.gd) ; QPA: RestrictionViaAlgebraHomomorphism (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Macaulay2: pushForward (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/pushForward-doc.m2)
formal: mathlib ModuleCat.restrictScalars
needs: 025.from-action 020.hom
test: C restricted to the reals has dimension 2. not: q^* is full (conjugation on C restricted to the reals).
from: op:rings:Rings.ParentMethods.free_module m:rings:free_module m:modules:change_ring api:025-A01 leaf:025-r01 api:026-A03 leaf:026-r03 ; Mathlib, the declaration under formal

### 025.restriction-composite-cell
kind: cell
statement: (pq)^*=q^*p^* for R-q->S-p->T, and id^*=id, by the identity function on each module; these cells satisfy the pentagon and unit conditions of a pseudofunctor.
as-functor: Invertible 2-cells between functors Mod_T->Mod_R; they make R|->Mod_R a pseudofunctor Rings^op->Cat.
why: none
origin: native
compute: total.
engines: none
formal: mathlib ModuleCat.restrictScalarsComp
needs: 025.restriction-of-scalars
test: For Z->Z[i]->C both routes give C with nz=z+...+z. not: q^*=p^* for two ring maps q,p:R->S (identity and conjugation of C).
from: api:026-A05 leaf:026-r05 ; Mathlib, the declaration under formal

### 025.restriction-forget-cell
kind: cell
statement: U_R q^*=U_S as functors Mod_S->Sets, and V_R q^*=V_S as functors Mod_S->Ab, with identity components.
as-functor: Invertible 2-cell for the triangle Mod_S->Mod_R->Sets and Mod_S->Sets.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Modules.ModulesOverRings.underlying_map_cartesianLift
needs: 025.restriction-of-scalars 025.forget-to-sets 025.forget-to-abelian-groups
test: An enumeration of U(N) is an enumeration of U(q^*N). not: rank_R(q^*N)=rank_S(N).
from: ; standard theory

### 025.extension-of-scalars
kind: functor
statement: q_!M=S tensor_R M for q:R->S, with s'(s tensor x)=s's tensor x, using S as (S,R)-bimodule, and M->q^*q_!M, x|->1 tensor x. Action on maps: id tensor f.
as-functor: q_!:Mod_R->Mod_S, left adjoint of q^*; preserves colimits, free, projective, finitely generated and finitely presented modules; exact iff S is flat as right R-module.
why: none
origin: derived 025.tensor 025.regular
compute: a presentation <X|T> of M gives <X|q(T)> of q_!M, for all computable q, with no ELA hypothesis.
engines: Magma: ChangeRing (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Oscar: change_base_ring (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: M ** S ; Sage: Module.base_extend, fp_graded change_ring (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/module.py)
formal: mathlib ModuleCat.extendScalars (commutative rings) ; new for noncommutative rings
needs: 025.tensor 025.restriction-of-scalars 025.right-modules
test: For q:Z->Z/3, q_!(Z/6)=Z/3; for q:Z->Q it is 0. not: M->q^*q_!M is injective (Z/2 and Q).
from: m:modules:base_extend m:modules:change_ring api:026-A06 leaf:026-r06 api:026-A07 leaf:026-r07 ; Mathlib, the declaration under formal

### 025.extension-restriction-adjunction
kind: universal
statement: Hom_S(S tensor_R M,N)=Hom_R(M,q^*N), h|->(x|->h(1 tensor x)), inverse k|->(s tensor x|->s k(x)).
as-functor: Adjunction q_! -| q^*. Unit x|->1 tensor x; counit S tensor_R q^*N->N, s tensor y|->sy, which is onto, and an isomorphism for all N iff q is an epimorphism of rings.
why: none
origin: derived 025.tensor-hom-adjunction 025.represented-by-regular
compute: total both ways.
engines: none
formal: mathlib ModuleCat.extendRestrictScalarsAdj (commutative rings) ; new for noncommutative rings
needs: 025.tensor-hom-adjunction 025.extension-of-scalars 025.represented-by-regular
test: C tensor_R C->C, s tensor y|->sy (R the reals) is onto with kernel of complex dimension 1. not: the unit is always injective.
from: api:026-A06 leaf:026-r06 api:026-A07 leaf:026-r07 ; Mathlib, the declaration under formal

### 025.extension-composite-cell
kind: cell
statement: T tensor_S (S tensor_R M)=T tensor_R M, t tensor (s tensor x)|->t p(s) tensor x, for R->S-p->T; R tensor_R M=M. q_!(R^(X))=S^(X), q_!(R)=S.
as-functor: Invertible 2-cells (pq)_!=p_!q_!, the mates of 025.restriction-composite-cell; coherent.
why: none
origin: derived 025.extension-restriction-adjunction 025.restriction-composite-cell
compute: total.
engines: none
formal: mathlib ModuleCat.extendScalarsComp (commutative rings) ; new for noncommutative rings and the values on free modules
needs: 025.extension-restriction-adjunction 025.restriction-composite-cell 025.free
test: Z->Q->C: both routes send Z^2 to C^2. not: q_! commutes with infinite products (Z->Q on prod Z/p).
from: ; Mathlib, the declaration under formal

### 025.extension-monoidal
kind: comparison
statement: For commutative R->S: S tensor (M tensor_R N)=(S tensor M) tensor_S (S tensor N), and S tensor T^d,Sym^d,Lambda^d,Gamma^d(M)=T^d,...(S tensor M). S tensor Hom_R(M,N)->Hom_S(S tensor M,S tensor N) is an isomorphism if M is finitely generated projective, or if S is flat and M finitely presented.
as-functor: q_! is strong symmetric monoidal; q^* is lax symmetric monoidal by the mate.
why: Hypotheses on Hom are of truth: R=Z, S=Z/2, M=Z/2, N=Z give 0->Z/2; S=Q, M=Q/Z=N fails finite presentation, 0 on the right and a nonzero left side.
origin: native
compute: total.
engines: none
formal: mathlib TensorProduct.AlgebraTensorModule.distribBaseChange, Module.FinitePresentation.isBaseChange_map (S flat, M finitely presented) ; new for the four powers and for Hom with M finitely generated projective
needs: 025.extension-of-scalars 025.tensor-monoidal 025.symmetric-power 025.exterior-power 025.divided-power
test: Lambda^2(Z^3) tensor Q=Lambda^2(Q^3). not: q^* is strong monoidal (C tensor_R C has real dimension 4, C tensor_C C has 2).
from: ; Mathlib, the declaration under formal

### 025.projection-formula
kind: comparison
statement: For commutative q:R->S: M tensor_R q^*N=q^*(q_!M tensor_S N), x tensor y|->(1 tensor x) tensor y, for every M in Mod_R and N in Mod_S.
as-functor: Natural isomorphism of functors Mod_R x Mod_S->Mod_R (in fact with values in Mod_S).
why: none
origin: derived 025.extension-restriction-adjunction 025.tensor-monoidal
compute: total.
engines: none
formal: mathlib TensorProduct.AlgebraTensorModule.cancelBaseChange
needs: 025.extension-restriction-adjunction 025.tensor-monoidal
test: Z/4 tensor_Z F_2^3=(Z/4 tensor F_2) tensor_{F_2} F_2^3=F_2^3. not: q_!(M) tensor_S q_!(N)=M tensor_R N as groups.
from: ; Mathlib, the declaration under formal

### 025.coextension-of-scalars
kind: functor
statement: q_*M=Hom_R(S,M), S as (R,S)-bimodule, with (sf)(t)=f(ts). Hom_R(q^*P,M)=Hom_S(P,q_*M), h|->(p|->(t|->h(tp))), inverse k|->(p|->k(p)(1)).
as-functor: q_*:Mod_R->Mod_S, right adjoint of q^*; preserves limits and injective modules. Unit P->q_*q^*P, p|->(t|->tp); counit f|->f(1).
why: none
origin: derived 025.hom-module 025.tensor-hom-adjunction
compute: S finitely presented as R-module over an ELA ring: 025.hom-from-presentation, plus the action.
engines: none
formal: mathlib ModuleCat.restrictCoextendScalarsAdj
needs: 025.hom-module 025.tensor-hom-adjunction 025.restriction-of-scalars
test: For Z->Z/n, q_*M={x: nx=0}. not: q_* =q_! for every q (Z->Z/n: M/nM against M[n], M=Z). They agree when S is finitely generated projective over R with S=Hom_R(S,R) as bimodules, as for group algebras of finite groups.
from: op:modules:Modules.Homsets.ParentMethods.base_ring api:026-A08 leaf:026-r08 ; Mathlib Algebra/Category/ModuleCat/ChangeOfRings.lean

### 025.bimodule-functor-classification
kind: theorem
statement: Every right exact functor Mod_R->Mod_S preserving direct sums is naturally isomorphic to B tensor_R - for the (S,R)-bimodule B=F(R) (Eilenberg-Watts). Every functor Mod_R^op->Ab sending colimits to limits is Hom_R(-,E), and every functor Mod_S->Mod_R with a left adjoint is Hom_S(B,-) for an (S,R)-bimodule B.
as-functor: Equivalence between (S,R)-bimodules and colimit-preserving additive functors Mod_R->Mod_S; composition is tensor product of bimodules.
why: none
origin: native
compute: B is read off by evaluating F at the regular module.
engines: none
formal: new from 025.canonical-presentation, 025.homothety and 025.right-modules
needs: 025.canonical-presentation 025.homothety 025.right-modules 025.tensor
test: q_! corresponds to S as (S,R)-bimodule. not: M|->M/tors(M) on Mod_Z is of the form B tensor M (it is not right exact: apply it to Z-2->Z->Z/2->0).
from: ; standard theory

### 025.morita-equivalence
kind: theorem
statement: Mod_R and Mod_S are equivalent iff there is a finitely generated projective generator P of Mod_R with S=End_R(P)^op; then Hom_R(P,-):Mod_R->Mod_S is an equivalence with inverse P tensor_S -. In particular M|->M^n, with M_n(R) acting on columns, is an equivalence Mod_R->Mod_{M_n(R)}.
as-functor: Equivalences of categories; they preserve exactness, projectivity, injectivity, flatness, simplicity, length, finite generation, and the centre, not rank, freeness or commutativity.
why: P finitely generated (truth): Hom(P,-) commutes with direct sums only for small P; R^(N) is a projective generator and Hom(R^(N),-) is not an equivalence.
origin: native
compute: given P by an idempotent matrix over a computable ring, both functors on finitely presented modules are computable.
engines: none
formal: mathlib MoritaEquivalence (the relation), ModuleCat.matrixEquivalence (matrix rings) ; new for the criterion by progenerators
needs: 025.bimodule-functor-classification 025.generator 025.is-projective 025.endomorphism-ring
test: K^2 is the only simple M_2(K)-module since K is the only simple K-module. not: Z and Z x Z are Morita equivalent (centres differ).
from: ; Mathlib, the declaration under formal

### 025.product-ring
kind: comparison
statement: For orthogonal central idempotents e_1,...,e_n with sum 1, i.e. R=R_1 x...x R_n, every module is M=e_1M+...+e_nM and Mod_R=prod Mod_{R_i}.
as-functor: Equivalence M|->(e_iM), inverse (M_i)|->prod M_i.
why: n finite (truth): for R=K^N the module K^N/K^(N) is nonzero and is killed by every e_i.
origin: native
compute: total.
engines: none
formal: lean-categories LeanCategories.Algebra.blockSubmodule_isInternal (M is the direct sum of the e_iM), LeanCategories.Algebra.blockSubmodule ; new for the equivalence Mod_R≃∏Mod_{R_i}
needs: 025.homothety 025.biproduct
test: A Z/6-module is a Z/2-module plus a Z/3-module. not: every direct sum decomposition of R as left module gives a product decomposition of R (M_2(K)).
from: ; Mathlib, the declaration under formal

### 025.localization
kind: functor
statement: For commutative R and a multiplicative set T, T^{-1}M is the set of fractions x/t with x/t=y/u iff v(ux-ty)=0 for some v in T; M->T^{-1}M is universal among maps to modules on which every t in T is bijective. T^{-1}M=T^{-1}R tensor_R M.
as-functor: Mod_R->Mod_{T^{-1}R}, exact, left adjoint of the fully faithful restriction. It preserves colimits, finite limits, tensor products.
why: Commutativity (truth of existence of fractions): for noncommutative R an Ore condition on T is needed; without it q_! for the universal localization need not be exact nor consist of fractions.
origin: native
compute: zero test: is there v in T with vx=0, i.e. T meets Ann(x); decidable for T the complement of a prime, or powers of an element, over an ELA ring.
engines: Oscar: localized rings and SubquoModule over them (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl)
formal: mathlib LocalizedModule, LocalizedModule.lift, IsLocalizedModule.isBaseChange
needs: 025.extension-of-scalars 025.filtered-colimit
test: (Z/6) localized at (2) is Z/2. not: M->T^{-1}M is injective (its kernel is the T-torsion).
from: ; Mathlib, the declaration under formal

### 025.generic-freeness
kind: theorem
statement: Let R be a noetherian domain, A a finitely generated commutative R-algebra and M a finitely generated A-module. There is f≠0 in R such that M_f is a free R_f-module.
as-functor: Statement on 025.localization after restriction of scalars A->R.
why: Domain (truth): for R=k[t]/(t²) and M=A=k, M_f is free over R_f only if R_f=0. Finitely generated algebra (truth): for R=ℤ and M=A=ℚ, ℚ is free over no ℤ[1/f].
origin: native
compute: A=R[x_1..x_n], M=A^m/N: a Groebner basis of N over the fraction field with elements in N; f is the product of its leading coefficients, and the standard monomials are a basis of M_f.
engines: none
formal: new from Module.FinitePresentation.exists_free_localizedModule_powers (the case A=R)
needs: 025.localization 025.free 022.finiteness-of-morphisms noetherian-rings.is-noetherian
test: R=ℤ, A=ℤ[x], M=ℤ[x]/(2x): M_f is free for f=2, and it is ℤ[1/2]. not: M is free (ℤ/2 over ℤ; there f=2 gives M_f=0).
from: ; standard theory

### 025.localization-subobjects
kind: theorem
statement: T^{-1} commutes with kernels, images, quotients, sums and finite intersections of submodules. Submodules of T^{-1}M correspond bijectively to submodules N of M with (tx in N, t in T => x in N), by contraction.
as-functor: Morphism of lattices Sub(M)->Sub(T^{-1}M), left adjoint of contraction, preserving finite meets.
why: Finite intersections (truth): localizing the intersection of all p^nZ at T=Z-{0} gives 0, the intersection of the localizations is Q.
origin: derived 025.localization
compute: generators of N localize to generators; contraction is a saturation (028.saturation-by-set).
engines: none
formal: mathlib Submodule.localized₀FrameHom (finite intersections and all sums), LinearMap.ker_localizedMap_eq_localized'_ker, LinearMap.localized'_range_eq_range_localizedMap, IsLocalizedModule.toLocalizedQuotient', Submodule.localized'gi (the Galois insertion with contraction) ; new for the bijection with the saturated submodules
needs: 025.localization 028.lattice
test: (4Z)_(2) contracts to 4Z and (3Z)_(2) to Z. not: localization is injective on Sub(M).
from: ; Mathlib, the declaration under formal

### 025.local-global
kind: theorem
statement: For commutative R: x=0 iff x/1=0 in M_m for every maximal ideal m; M=0 iff all M_m=0; f is injective, surjective or an isomorphism iff every f_m is; M is flat iff every M_m is flat over R_m. If f_1..f_n generate R as an ideal, the same holds with the localizations at the f_i, and M is finitely generated or finitely presented iff every M_{f_i} is.
as-functor: M->prod_m M_m is injective, and the family of functors (-)_m is jointly faithful exact.
why: Finite generation is not local at maximal ideals (truth): for M the sum over p of (1/p)Z/Z in Q/Z each M_(p)=Z/p, and M is not finitely generated.
origin: derived 025.localization 025.is-injective 025.is-surjective
compute: for finitely presented M over an ELA ring only the finitely many primes of the support need testing when length is finite; f=0 is tested directly instead.
engines: none
formal: mathlib Module.support_eq_empty_iff, injective_of_localized_maximal, surjective_of_localized_maximal, bijective_of_localized_maximal, Module.flat_of_isLocalized_maximal, Module.Finite.of_localizationSpan_finite, Module.FinitePresentation.of_localizationSpan
needs: 025.localization 025.is-injective 025.is-surjective 025.is-flat
test: Q/Z=0 locally at no prime p. not: M_m=N_m for all m implies M=N (invertible non-free ideals).
from: ; Mathlib, the declaration under formal

### 025.faithfully-flat-descent
kind: theorem
statement: For commutative R->S faithfully flat, M|->(S tensor_R M, canonical phi) is an equivalence from Mod_R to S-modules N with an isomorphism phi:N tensor_R S->S tensor_R N over S tensor_R S satisfying the cocycle condition; the inverse is {y: phi(y tensor 1)=1 tensor y}. M is finitely generated, finitely presented, flat, or finitely generated projective iff S tensor M is.
as-functor: Comonadicity of q_!.
why: Faithful flatness (truth, sufficient): for R=Z, S=Q the functor kills Z/2. The exact condition is that q is pure as a map of R-modules.
origin: native
compute: for S free of finite rank over R: a finite linear system.
engines: none
formal: mathlib comonadicExtendScalars (extension of scalars is comonadic) ; new for the description by descent data and the inverse, and for descent of the four finiteness properties
needs: 025.extension-restriction-adjunction 025.is-flat 025.localization
test: A real vector space is a complex one with a conjugate-linear involution. not: freeness descends (an invertible ideal of a Dedekind domain is free on a Zariski cover).
from: ; Mathlib, the declaration under formal

### 025.completion
kind: functor
statement: For an ideal I of commutative R, the I-adic completion is lim_n M/I^nM with M->M^, whose kernel is the intersection of the I^nM. M is I-adically complete if this map is an isomorphism.
as-functor: Mod_R->Mod_{R^}, preserving surjections. For R noetherian it is exact on finitely generated modules, and R^ tensor M=M^ there.
why: Noetherian and finitely generated (truth): completion of sum_N Z at p is not the sum of copies of Z_p, so tensor comparison fails; exactness also fails outside this class.
origin: derived 025.limit 025.quotient
compute: the n-th truncation is a quotient; elements are compatible sequences.
engines: none
formal: mathlib AdicCompletion, AdicCompletion.of, AdicCompletion.of_bijective_iff, IsHausdorff.iInf_pow_smul
needs: 025.limit 025.quotient 025.tensor
test: Z at (p) gives Z_p, and Q at (p) gives 0. not: M->M^ is always injective.
from: ; Mathlib, the declaration under formal

### 025.annihilator
kind: functor
statement: Ann_R(M)={r: rx=0 for all x in M}, a two-sided ideal, the kernel of R->End_Z(M). It is the intersection of the point annihilators. If N is a submodule or quotient of M then Ann(M) is contained in Ann(N); Ann(sum M_i)=intersection of Ann(M_i).
as-functor: On isomorphisms, Core(Mod_R)->discrete set of two-sided ideals. On monomorphisms and epimorphisms: contravariant, respectively covariant, to the poset of two-sided ideals ordered by inclusion.
why: A general map M->N gives no inclusion (truth): 0:Z/2->Z/3.
origin: derived 025.from-action 047.ideal
compute: commutative ELA ring, M=<x_1..x_n|...>: the intersection of the ideals (0:x_i). For noncommutative R infinitely many points enter, and generators do not suffice.
engines: Oscar: annihilator (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; CAP: Annihilator (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap) ; Singular: Ann (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/primdec.lib) ; QPA: AnnihilatorOfModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Macaulay2: ann
formal: mathlib Module.annihilator
needs: 025.from-action 025.point-annihilator 047.ideal
test: Ann(Z/4+Z/6)=12Z and Ann(Q/Z)=0. not: Ann(M)≠0 whenever every element of M is torsion.
from: api:025-A24 leaf:025-r24 api:025-A25 leaf:025-r25 ; Mathlib, the declaration under formal

### 025.point-annihilator
kind: method
statement: Ann_R(x)={r: rx=0}, a left ideal, with Rx=R/Ann_R(x). Ann(f(x)) contains Ann(x).
as-functor: Functor from the elements category of U (049 at fixed R) to left ideals of R ordered by inclusion.
why: none
origin: derived 025.represented-by-regular 025.kernel
compute: ELA ring and M finitely presented: a syzygy computation.
engines: Oscar: annihilator (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: ann ; Magma: Annihilator
formal: mathlib Ideal.torsionOf
needs: 025.represented-by-regular 025.kernel
test: Ann((1,1) in Z/4+Z/6)=12Z. not: Ann(x) is two-sided for all R (e_1 in K^2 over M_2(K)).
from: api:025-A26 leaf:025-r26 ; Mathlib, the declaration under formal

### 025.fixed-by-operators
kind: method
statement: For a set E of endomorphisms of M: M^E={x: e(x)=x for all e in E} is a submodule, the intersection of the kernels ker(e-1), and M_E=M/span{e(x)-x} is the largest quotient on which E acts trivially. For any f in End(M), ker f and coker f are the case e=1-f.
as-functor: Limit and colimit of the diagram of M with loops E; functors on modules with E-action.
why: none
origin: derived 025.limit 025.colimit
compute: E finite and M finitely presented over an ELA ring: the kernel of M->M^|E|, x|->(e(x)-x)_e, and the cokernel of the sum of the maps e-1.
engines: none
formal: mathlib LinearMap.eqLocus (one endomorphism, taken with the identity) ; new for a set of endomorphisms and the coinvariants
needs: 025.limit 025.colimit
test: For the swap on Z^2, M^E=Z(1,1) and M_E=Z. not: M^E->M_E is always an isomorphism (the swap on Z^2: multiplication by 2).
from: api:025-A26 leaf:025-r26 ; Mathlib, the declaration under formal

### 025.support
kind: method
statement: For commutative R, Supp(M)={p in Spec R: M_p≠0}={p: Ann(x) is contained in p for some x}. For 0->M'->M->M''->0 exact, Supp(M)=Supp(M') union Supp(M''). For finitely generated M it is V(Ann M), closed.
as-functor: Core(Mod_R)->subsets of Spec R; it grows along monomorphisms and shrinks along epimorphisms.
why: Finite generation in the last statement (truth): for M=sum_p Z/p over Z, Supp is the set of (p) without (0), and V(Ann M)=Spec Z. Commutativity: Spec and localization at p are commutative notions.
origin: native
compute: finitely presented M over a commutative ELA ring: Fitt_0 or Ann defines the closed set.
engines: none
formal: mathlib Module.support, Module.mem_support_iff_exists_annihilator, Module.support_of_exact, Module.support_eq_zeroLocus
needs: 025.localization 025.annihilator
test: Supp(Z/12)={(2),(3)}. not: Supp(M tensor N)=Supp M intersect Supp N for all M,N (M=N=Q/Z: the tensor product is 0).
from: ; Mathlib, the declaration under formal

### 025.associated-primes
kind: method
statement: Ass(M)={p prime of commutative R: p=Ann(x) for some x}={p: R/p embeds in M}. Ass(M') is contained in Ass(M), which is contained in Ass(M') union Ass(M''). For R noetherian: M≠0 implies Ass(M)≠empty, the zero divisors on M are the union of Ass(M), the minimal elements of Supp(M) lie in Ass(M), and Ass(M) is finite for finitely generated M.
as-functor: Core(Mod_R)->subsets of Spec R; monotone for monomorphisms only.
why: Noetherian (truth): for R=k[x_1,x_2,..]/(x_i^2) the module R has no associated prime.
origin: native
compute: M finitely generated over a polynomial ring over a computable field with factorization: module primary decomposition or Ext^i supports.
engines: Singular: modDec, zeroMod (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/mprimdec.lib) ; Macaulay2: associatedPrimes, primaryDecomposition
formal: mathlib associatedPrimes, isAssociatedPrime_iff_exists_injective_linearMap, associatedPrimes.subset_of_injective, associatedPrimes.subset_union_of_exact, associatedPrimes.nonempty, biUnion_associatedPrimes_eq_zero_divisors, Module.associatedPrimes.minimalPrimes_annihilator_subset_associatedPrimes, associatedPrimes.finite ; new for the minimal primes of the support of a module that is not finitely generated
needs: 025.point-annihilator 047.ideal
test: Ass(Z+Z/6)={(0),(2),(3)}. not: Ass(M'')is contained in Ass(M) (Z->Z/2).
from: ; Mathlib, the declaration under formal

### 025.torsion
kind: functor
statement: tors(M)={x: rx=0 for some regular r in R}, for commutative R; regular means neither left nor right zero divisor. It is a submodule and tors(M/tors M)=0. The comparison with the kernel of M->Q(R) tensor M is 025.torsion-definitions.
as-functor: Mod_R->Mod_R, a left exact subfunctor of the identity, f(tors M) in tors N; idempotent radical.
why: Commutativity (truth), or a left Ore condition: for a domain R with Ra∩Rb=0, a,b≠0, the elements (1,0),(0,1) of R/Ra+R/Rb are torsion and their sum is not.
origin: native
compute: finitely generated over a PID by diagonalization; over a commutative ELA domain by saturating the relations by one nonzero element, or as the kernel of the double dual map.
engines: Sage: invariants of FGP modules over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py)
formal: mathlib Submodule.torsion
needs: 020.regular-elements 025.point-annihilator 025.homothety
test: tors(Z+Z/4)=Z/4 and tors(R*)={-1,1} for the multiplicative group of the reals. not: tors(prod_p Z/p)=prod_p Z/p.
from: api:025-A24 leaf:025-r24 api:025-A25 leaf:025-r25 ; Mathlib, the declaration under formal

### 025.torsion-definitions
kind: comparison
statement: Three notions. T1={x: rx=0, some regular r}; T2={x: rx=0, some r≠0}; T3=ker(M->Q tensor M), Q the total ring of fractions. For commutative R: T1=T3, contained in T2 as soon as R≠0. For a domain T1=T2=T3. "Torsion-free" in 072 means T1=0.
as-functor: T1=T3 is a functor (025.torsion). T2 is a natural family of subsets, not of submodules.
why: Domain (truth): for R=Z/6=M, T1=0 and T2={0,2,3,4}, not closed under 2+3=5. Commutative: see 025.torsion.
origin: native
compute: T2 for x: is Ann(x)≠0. T1: does Ann(x) contain a regular element.
engines: none
formal: mathlib Submodule.torsion (T1), Submodule.isTorsionFree_iff_torsion_eq_bot (domains) ; new for T2, T3 and the comparisons
needs: 025.torsion 025.point-annihilator 025.localization
test: Over Z/4, T1(Z/4)=0 and T2(Z/4)={0,2}. not: torsion-free in the sense T2=0 holds for R=Z/4 as a module over itself.
from: ; Mathlib, the declaration under formal

### 025.torsion-free-quotient
kind: universal
statement: M->M/tors(M) is universal for maps from M to torsion-free modules, commutative R. The sequence 0->tors M->M->M/tors M->0 is natural; it need not split.
as-functor: Left adjoint of the inclusion of 072-torsion-free-modules in Mod_R.
why: none
origin: derived 025.torsion 025.quotient
compute: as 025.torsion.
engines: none
formal: mathlib Submodule.QuotientTorsion.torsion_eq_bot
needs: 025.torsion 025.quotient
test: (Z+Z/4)/tors=Z. not: tors(M) is a direct summand of every M (prod_p Z/p over Z).
from: api:025-A25 leaf:025-r25 ; Mathlib, the declaration under formal

### 025.free-torsion-splitting
kind: decision
statement: R commutative. M≅F⊕T with F free and T torsion iff M/tors(M) is free; then T=tors(M) and F≅M/tors(M). The submodules F'⊆M with M=F'⊕tors(M) are a torsor under Hom(M/tors(M),tors(M)). The class of these modules is closed under direct sums. Over a principal ideal domain it contains every finitely generated module.
as-functor: the pair (tors(M),M/tors(M)) is functorial; the complement F' is a choice and is not functorial.
why: R commutative: tors(M) is a submodule. M/tors(M) free: a torsion-free module need not be free or projective; "finitely generated" for principal ideal domains: ℚ over ℤ is torsion-free and not free.
origin: derived 025.torsion-free-quotient 025.split-sequence 025.free
compute: for finitely presented modules over a principal ideal domain by the Smith normal form
engines: none
formal: new Submodule.torsion, Module.Free, IsCompl
needs: 025.torsion 025.torsion-free-quotient 025.split-sequence 025.free
test: ℤ⊕ℤ/4 has 4 complements of its torsion submodule. not: every torsion-free module over ℤ[√−5] is free (the ideal (2,1+√−5)).
from: ; lean-categories #101

### 025.torsion-by-set
kind: method
statement: For a subset A of R, M[A]={x: ax=0 for all a in A}. If A is a right ideal, or R is commutative, it is a submodule; for a two-sided ideal I, M[I]=Hom_R(R/I,M) is the largest submodule that is an R/I-module, and M/IM=R/I tensor M the largest such quotient.
as-functor: M|->M[I] is right adjoint and M|->M/IM left adjoint of Mod_{R/I}->Mod_R.
why: Condition on A (truth): in K^2 over M_2(K), the kernel of one matrix is not a submodule.
origin: derived 025.coextension-of-scalars 025.extension-of-scalars
compute: I finitely generated, M finitely presented, ELA ring: kernel of M->M^k.
engines: SymPy: multiply_ideal for IM (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py)
formal: mathlib Submodule.torsionBySet (commutative R) ; new for a noncommutative ring and Hom_R(R/I,M)
needs: 025.coextension-of-scalars 025.extension-of-scalars
test: (Z/12)[2]=6Z/12 and (Z/12)/2=Z/2. not: M[I] and M/IM are isomorphic for all M (M=Z).
from: ; Mathlib, the declaration under formal

### 025.primary-component
kind: method
statement: For commutative R and an ideal I, Gamma_I(M)={x: I^n x=0 for some n}, the I-power torsion. If M is torsion over a Dedekind domain (for example Z), M is the direct sum of its Gamma_p(M) over nonzero primes p; for any commutative R and pairwise coprime ideals I_1,..,I_n whose product kills M, M is the direct sum of the M[I_j].
as-functor: Left exact functor Mod_R->Mod_R, colim_n Hom(R/I^n,-). Its derived functors are 025.local-cohomology.
why: Dedekind (truth): over K[x,y], M=K[x,y]/(x^2,xy) is torsion with Gamma_(x)(M)=M and Gamma_(x,y)(M)=Kx≠0, so the sum over primes is not direct.
origin: derived 025.torsion-by-set 025.filtered-colimit
compute: the increasing chain M[I^n] is stationary for noetherian M; saturation computes the limit.
engines: Oscar: saturation (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: saturate
formal: mathlib Submodule.torsionBySet (M[I] for one ideal), Submodule.torsionBySet_isInternal, Submodule.isInternal_prime_power_torsion (M finitely generated torsion over a Dedekind domain) ; new for Γ_I and for the decomposition without finite generation
needs: 025.torsion-by-set 025.filtered-colimit
test: Gamma_2(Q/Z)=Z[1/2]/Z. not: Gamma_p(M) is a direct summand of every abelian group M.
from: ; Mathlib, the declaration under formal

### 025.simple
kind: method
statement: M is simple if M≠0 and its only submodules are 0 and M; equivalently M=R/m for a maximal left ideal m; equivalently every nonzero x generates M.
as-functor: Predicate on Mod_R; the full subcategory is simple-modules-r.
why: none
origin: native
compute: finite M, or finite dimensional over a field: MeatAxe. Commutative R, M cyclic: maximality of Ann(M).
engines: GAP: MTX.IsIrreducible (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Magma: IsIrreducible (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Hecke: is_irreducible (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; QPA: IsSimpleQPAModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd)
formal: mathlib IsSimpleModule
needs: 028.lattice 025.point-annihilator
test: Z/p and K^2 over M_2(K) are simple. not: 0 is simple, or Z has a simple submodule.
from: ; Mathlib, the declaration under formal

### 025.semisimple
kind: method
statement: M is semisimple if it is a sum of simple submodules; equivalently a direct sum of simple modules; equivalently every submodule has a complement. 0 is semisimple. Isotypic decomposition: 084-group-modules.
as-functor: Predicate; the full subcategory semisimple-modules-r is closed under submodules, quotients and arbitrary direct sums, not under extensions.
why: No finiteness is needed. Zorn's lemma is used for "sum of simples implies direct sum" and for complements when M is not finitely generated.
origin: native
compute: finite length modules over finite-dimensional algebras over computable fields: radical is 0.
engines: QPA: IsSemisimpleModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Magma: IsSemisimple (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib IsSemisimpleModule (every submodule has a complement), sSup_simples_eq_top_iff_isSemisimpleModule, IsSemisimpleModule.exists_linearEquiv_dfinsupp
needs: 025.simple 028.complement 025.direct-sum
test: Z/6 is semisimple over Z and Z/4 is not. not: every product of simple modules is semisimple over Z (prod_p Z/p).
from: ; Mathlib, the declaration under formal

### 025.density
kind: theorem
statement: If M is semisimple, E=End_R(M), g in End_E(M) and x_1,..,x_n in M, there is r in R with rx_i=g(x_i) for all i.
as-functor: Statement on the map R->End_E(M): its image is dense in the finite topology.
why: n finite (truth): for R=K+(finite rank operators) on M=K^(N), E=K, and the shift is not in R.
origin: native
compute: for M finite over E, r is found by solving a linear system.
engines: none
formal: mathlib jacobson_density
needs: 025.semisimple 025.double-centralizer
test: R=M_n(K), M=K^n: every K-linear map is given by some r. not: the conclusion holds for every M (R=Z, M=Q, E=Q, g=1/2, x_1=1).
from: ; Mathlib, the declaration under formal

### 025.schur-lemma
kind: theorem
statement: A linear map between simple modules is 0 or an isomorphism; End_R(M) is a division ring for M simple. If R is an algebra over an algebraically closed field K and M is finite dimensional over K, End_R(M)=K.
as-functor: The full subcategory of simple modules and nonzero maps is a groupoid.
why: Algebraically closed (truth): for K the reals, K[x]/(x^2+1) over K[x] has endomorphism ring C. Finite dimension (truth): K(x) over K(x).
origin: native
compute: total.
engines: none
formal: mathlib LinearMap.bijective_or_eq_zero, Module.End.instDivisionRing, IsSimpleModule.algebraMap_end_bijective_of_isAlgClosed
needs: 025.simple 025.kernel 025.image
test: Hom_Z(Z/2,Z/3)=0. not: End_R(M) is a field for every simple M (the quaternions as a module over themselves).
from: ; Mathlib, the declaration under formal

### 025.socle
kind: functor
statement: soc(M) is the sum of all simple submodules, equivalently the intersection of all essential submodules, the largest semisimple submodule.
as-functor: Mod_R->semisimple-modules-r, right adjoint of the inclusion; subfunctor of the identity, left exact; soc(sum M_i)=sum soc(M_i), soc(N)=N∩soc(M).
why: none
origin: native
compute: finite dimensional over an algebra over a computable field: elements killed by the radical.
engines: QPA: SocleOfModule, SocleOfModuleInclusion (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; GAP: MTX.BasisSocle (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Magma: Socle (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib sSup_simples_eq_top_iff_isSemisimpleModule, IsSemisimpleModule.sSup_simples_le (the supremum of the simple submodules, without a name) ; lean-categories LeanCategories.Algebra.IsEssentialExtension (commutative R) ; new for the socle and its two descriptions
needs: 025.semisimple 028.sum
test: soc(Z/12)=2Z/12 and soc(Z)=0. not: soc(M/soc M)=0 for all M (Z/4).
from: ; standard theory

### 025.radical
kind: functor
statement: rad(M) is the intersection of all maximal submodules (M itself if there are none), equivalently the sum of all superfluous submodules. For the regular module it is the Jacobson radical J(R), a two-sided ideal. J(R)M is contained in rad(M), with equality for M projective, and for all M when R/J(R) is semisimple.
as-functor: Mod_R->Mod_R, subfunctor of the identity; rad(M/rad M)=0; rad(sum M_i)=sum rad(M_i). M|->M/rad M preserves epimorphisms.
why: No finiteness is needed. Zorn's lemma is used for the description by superfluous submodules (a maximal submodule above a non-superfluous cyclic one). Projective or R/J(R) semisimple for J(R)M=rad(M): for R=Z and M=Z/p^2, J(Z)M=0 but rad(M)=pM.
origin: native
compute: finite dimensional over an algebra over a computable field: J(R)M.
engines: QPA: RadicalOfModule, RadicalOfModuleInclusion (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; GAP: MTX.BasisRadical (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Magma: JacobsonRadical (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib Module.jacobson, Ring.jacobson, Ring.jacobson_smul_top_le ; new for the sum of the superfluous submodules and for the two cases of equality
needs: 028.maximal-submodule 028.intersection
test: rad(Z/12)=6Z/12 and rad(Z)=0. not: rad(M)≠M for M≠0 (Q over Z has no maximal submodule).
from: ; Mathlib, the declaration under formal

### 025.top
kind: functor
statement: top(M)=M/rad(M). M->top(M) is initial among maps to modules with zero radical. If M is finitely generated and M≠0 then top(M)≠0. If M is artinian, top(M) is semisimple.
as-functor: Mod_R->{modules with rad=0}, left adjoint of the inclusion.
why: Finitely generated: Q over Z. Artinian for semisimplicity: top(Z)=Z. Zorn's lemma gives the maximal submodule.
origin: derived 025.radical 025.quotient
compute: as 025.radical.
engines: QPA: TopOfModule, TopOfModuleProjection (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib Module.jacobson_quotient_jacobson
needs: 025.radical 025.quotient
test: top(Z/12)=Z/6. not: top(M) is semisimple for all M.
from: ; Mathlib, the declaration under formal

### 025.loewy-series
kind: functor
statement: Radical series rad^{i+1}(M)=rad(rad^i M), socle series soc^{i+1}(M)/soc^i(M)=soc(M/soc^i M). If M has finite length both reach 0, respectively M, after the same number of steps, the Loewy length.
as-functor: Functors Mod_R->filtered modules (079), decreasing and increasing.
why: Finite length (truth): for Q over Z the radical series is constant and the socle series is 0.
origin: derived 025.radical 025.socle
compute: finite-dimensional modules over a computable field.
engines: QPA: RadicalSeries, SocleSeries, LoewyLength (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Magma: SocleSeries, SocleFactors (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: new iteration of 025.radical and 025.socle
needs: 025.radical 025.socle
test: Z/8 has both series 0<4Z/8<2Z/8<Z/8, Loewy length 3. not: the two series always coincide (K[x,y]/(x^2,xy,y^3)).
from: ; standard theory

### 025.composition-series
kind: method
statement: A finite chain 0=M_0<M_1<...<M_n=M with every M_i/M_{i-1} simple. It exists iff M is noetherian and artinian. Two of them have the same length and the same simple factors up to order and isomorphism (Jordan-Holder).
as-functor: The multiset of isomorphism classes of factors is an invariant Core(Mod_R)->multisets, additive on short exact sequences; a chosen series is data on M.
why: Finite chain (truth): sum_N K has infinite well-ordered chains with simple factors and no finite one.
origin: native
compute: M finite, or finite dimensional over a computable field with a MeatAxe; over Z by factoring the order.
engines: GAP: MTX.BasesCompositionSeries, MTX.CompositionFactors (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: composition_series, composition_factors (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; Magma: CompositionSeries, CompositionFactors (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib CompositionSeries.jordan_holder
needs: 025.simple 028.order
test: Z/12 has factors Z/2,Z/2,Z/3. not: modules with the same factors are isomorphic (Z/4, Z/2+Z/2).
from: ; Mathlib, the declaration under formal

### 025.length
kind: method
statement: length(M) in N or infinity is the supremum of n over chains M_0<M_1<...<M_n of submodules. It is finite iff a composition series exists, and then is its length. length(M)=length(M')+length(M'') for 0->M'->M->M''->0 exact.
as-functor: Core(Mod_R)->discrete set N union {infinity}; monotone along monomorphisms and epimorphisms.
why: Infinite values are allowed; finiteness is the case where a composition series exists.
origin: native
compute: from a composition series, or for M over a computable local ring by a filtration.
engines: Oscar: length (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/local_rings.jl)
formal: mathlib Module.length
needs: 025.composition-series 025.exact-sequence
test: length(Z/12)=3 and length(Z)=infinity. not: length equals vector space dimension for modules over any K-algebra (C over R[x]).
from: ; Mathlib, the declaration under formal

### 025.noetherian
kind: method
statement: M is noetherian if every submodule is finitely generated, equivalently ascending chains of submodules are stationary, equivalently every nonempty set of submodules has a maximal element. For 0->M'->M->M''->0 exact, M is noetherian iff M' and M'' are.
as-functor: Predicate; subcategory noetherian-modules-r. R is left noetherian iff _R R is, iff all finitely generated modules are.
why: Finite generation of all submodules is the definition; the passage from R to modules needs M finitely generated (truth): Q over Z. Dependent choice is used for "chain condition implies maximal elements and finite generation".
origin: native
compute: decided from theorems on R (Hilbert basis, finiteness) and finite generation of M, not by enumeration of submodules.
engines: none
formal: mathlib IsNoetherian, isNoetherian_iff, set_has_maximal_iff_noetherian, isNoetherian_iff_submodule_quotient
needs: 028.lattice 028.span
test: Z^n is noetherian. not: a submodule of a finitely generated module is finitely generated (R=K[x_1,x_2,..]).
from: ; Mathlib, the declaration under formal

### 025.coherent
kind: decision
statement: M is coherent iff M is finitely generated and every finitely generated submodule of M is finitely presented. R is left coherent iff _R R is coherent, iff the kernel of every map between finitely presented left modules is finitely generated. Then a left module is coherent iff it is finitely presented, and the finitely presented modules are an abelian subcategory closed under kernels, cokernels and extensions. For every ring the coherent modules have these three closure properties in Mod_R.
as-functor: Predicate on Mod_R invariant under isomorphism; the full subcategory of coherent modules is abelian and its inclusion is exact.
why: every finitely generated submodule: for R=k[x_1,x_2,…]/(x_i x_j) the module R is finitely presented and its submodule (x_1)≅R/(x_1,x_2,…) is not. Left and right coherence are different conditions.
origin: native
compute: decided by theorems on R: noetherian rings, and polynomial rings in any set of variables over a commutative noetherian ring, are coherent; it is not a search over submodules.
engines: none
formal: new from Module.FinitePresentation and Submodule.FG
needs: 058.finitely-generated 028.submodule 025.kernel finitely-presented-modules-r.from-presentation
test: k[x_1,x_2,…] is coherent and not noetherian. not: every ring is coherent (k[x_1,x_2,…]/(x_i x_j), k a field).
from: ; standard theory

### 025.artinian
kind: method
statement: M is artinian if descending chains of submodules are stationary, equivalently every nonempty set of submodules has a minimal element. For 0->M'->M->M''->0 exact, M is artinian iff M' and M'' are. A left artinian ring is left noetherian (Hopkins-Levitzki).
as-functor: Predicate; subcategory artinian-modules-r.
why: None in the definition; finiteness of length follows only for rings or modules that are also noetherian. Dependent choice is used for "chain condition implies minimal elements".
origin: native
compute: as 025.noetherian, from theorems.
engines: none
formal: mathlib IsArtinian, set_has_minimal_iff_artinian, isArtinian_iff_submodule_quotient, IsSemiprimaryRing.isNoetherian_iff_isArtinian (Hopkins–Levitzki)
needs: 028.lattice
test: Z[1/p]/Z is artinian and not noetherian. not: every noetherian module is artinian (Z).
from: ; Mathlib, the declaration under formal

### 025.indecomposable
kind: method
statement: M is indecomposable if M≠0 and M=A+B (direct) implies A=0 or B=0; equivalently End_R(M)≠0 has only the idempotents 0 and 1. If End_R(M) is local, M is indecomposable; the converse holds for finite length M.
as-functor: Predicate on Core(Mod_R).
why: Finite length for the converse (truth): Z over Z, End=Z is not local.
origin: native
compute: finite dimensional over a computable field: search idempotents modulo the radical of End(M).
engines: QPA: IsIndecomposableModule (https://github.com/gap-packages/qpa/blob/master/lib/moduledecomp.gd) ; Magma: IsDecomposable (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: mathlib CategoryTheory.Indecomposable ; new for the criterion by idempotents and local endomorphism rings
needs: 025.biproduct 025.endomorphism-ring
test: Z/4 and Q are indecomposable over Z. not: indecomposable implies simple.
from: ; Mathlib, the declaration under formal

### 025.idempotent-splitting
kind: comparison
statement: Direct decompositions M=A+B correspond to idempotents e in End_R(M) by e = projection onto A along B, A=im e, B=ker e. Finite decompositions correspond to complete orthogonal families of idempotents.
as-functor: Bijection, natural for isomorphisms of M; every idempotent splits in Mod_R.
why: none
origin: derived 025.kernel 025.image 025.endomorphism-ring
compute: total: im e=ker(1-e).
engines: none
formal: mathlib LinearMap.IsProj
needs: 025.kernel 025.image 025.endomorphism-ring 025.biproduct
test: e=(1,0;1,0) on Z^2 has image Z(1,1) and kernel Z(0,1). not: the complement of A is determined by A.
from: ; Mathlib, the declaration under formal

### 025.krull-schmidt
kind: theorem
statement: If M=sum_{i in I} M_i=sum_{j in J} N_j with all End(M_i) and End(N_j) local, there is a bijection s:I->J with M_i=N_{s(i)} up to isomorphism (Azumaya, any I). Every finite length module is a finite sum of such modules, so its decomposition into indecomposables is unique up to isomorphism and order.
as-functor: On isomorphism classes: finite length modules form the free commutative monoid on indecomposables.
why: Local endomorphism rings (truth): for a Dedekind domain R and ideals I,J, I+J=R+IJ, all four are indecomposable, and I, J need not be free.
origin: native
compute: finite dimensional over a computable field, by decomposition and pairwise isomorphism tests.
engines: QPA: DecomposeModuleWithMultiplicities (https://github.com/gap-packages/qpa/blob/master/lib/moduledecomp.gd) ; Magma: DirectSumDecomposition (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations)
formal: new exchange argument from 025.idempotent-splitting; no Mathlib declaration
needs: 025.indecomposable 025.idempotent-splitting 025.fitting-lemma 021.free-commutative-monoid
test: Z/12=Z/4+Z/3 is the only decomposition type. not: Krull-Schmidt holds for all finitely generated projective modules.
from: ; standard theory

### 025.fitting-lemma
kind: theorem
statement: If M has finite length n and f in End_R(M), then M=ker(f^n)+im(f^n), direct; f is nilpotent on the first summand and an automorphism on the second. So if M is indecomposable every f is nilpotent or invertible, and End_R(M) is local.
as-functor: Functor from modules with an endomorphism, finite length, to pairs (nilpotent part, invertible part).
why: Finite length (truth): 2 on Z has ker=0, im=2^nZ and no such decomposition.
origin: native
compute: n as bound; kernels and images of powers.
engines: none
formal: mathlib LinearMap.eventually_isCompl_ker_pow_range_pow ; new for the local endomorphism ring
needs: 025.length 025.kernel 025.image 025.biproduct
test: f=2 on Z/12: ker f^2=3Z/12, im f^2=4Z/12. not: the statement holds with exponent 1 (2 on Z/4).
from: ; Mathlib, the declaration under formal

### 025.essential-superfluous
kind: method
statement: N in M is essential if N∩S=0 implies S=0 for submodules S; N is superfluous if N+S=M implies S=M. A mono i:N->M is essential iff every g with gi mono is mono; an epi p with superfluous kernel is one such that every g with pg epi is epi.
as-functor: Predicates on Mono and Epi arrows; both classes are closed under composition.
why: none
origin: native
compute: finite length over a computable field: N contains soc(M); N lies in rad(M).
engines: none
formal: lean-categories LeanCategories.Algebra.IsEssentialExtension
needs: 028.intersection 028.sum
test: Z in Q is essential; 2Z/4 in Z/4 is both. not: 2Z in Z is superfluous (2Z+3Z=Z).
from: ; standard theory

### 025.injective-hull
kind: method
statement: Every M has an essential extension M->E(M) with E(M) injective; it is a maximal essential extension and a minimal injective one. For two of them there is an isomorphism over M, not unique. E(M+N)=E(M)+E(N).
as-functor: Not a functor: an object is assigned up to non-unique isomorphism over M. f:M->N extends to E(M)->E(N), not canonically.
why: Existence uses Zorn's lemma (choice of a maximal essential extension); it is infinite data in general.
origin: native
compute: M finite dimensional over a finite-dimensional K-algebra: dual of the projective cover of the K-dual.
engines: QPA: InjectiveEnvelope (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Magma: InjectiveHull (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html)
formal: lean-categories LeanCategories.Algebra.IsInjectiveHull
needs: 025.essential-superfluous 025.is-injective-module
test: E(Z)=Q and E(Z/p)=Z[1/p]/Z. not: E is a functor with M->E(M) natural (identity of Z/2 extends to several maps of E, and no functorial choice exists for Mod_Z).
from: ; standard theory

### 025.projective-cover
kind: method
statement: A projective cover of M is an epi P->M, P projective, with superfluous kernel; unique up to non-unique isomorphism over M. Every finitely generated M has one iff R is semiperfect; every M has one iff R is left perfect.
as-functor: Partial assignment up to non-unique isomorphism; not a functor.
why: Conditions on R (truth): over Z, Z/2 has no projective cover since kernels nZ of Z->Z/n are not superfluous.
origin: native
compute: finite dimensional over a finite-dimensional K-algebra: lift top(M).
engines: QPA: ProjectiveCover (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Magma: ProjectiveCover (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html)
formal: new from CategoryTheory.Projective and 025.essential-superfluous
needs: 025.essential-superfluous 025.is-projective
test: Over Z_(p), Z_(p)->Z/p is a projective cover. not: Q over Z has a projective cover.
from: ; standard theory

### 025.pure-submodule
kind: method
statement: N in M is pure if A tensor_R N->A tensor_R M is injective for every right module A (finitely presented A suffice); equivalently every finite system sum_j r_ij x_j=n_i, n_i in N, solvable in M is solvable in N; equivalently the inclusion is a filtered colimit of split monomorphisms.
as-functor: Class of monomorphisms closed under composition, directed unions and pushouts.
why: Finite systems (truth): Z_(p) in Z_p is pure, while the infinite system x-s_n=p^n y_n (n>=0), with integers s_n converging to a p-adic number outside Z_(p), is solvable only in Z_p.
origin: native
compute: over a PID: N∩rM=rN for all r. In general, for M/N finitely presented purity is splitness.
engines: none
formal: lean-categories Submodule.IsPure
needs: 025.tensor 028.submodule 025.filtered-colimit
test: sum_p Z/p in prod_p Z/p is pure and not a summand. not: 2Z in Z is pure.
from: ; standard theory

### 025.pure-injective
kind: decision
statement: M is pure-injective iff Hom_R(-,M) turns every pure exact sequence into an exact one, iff every pure monomorphism M->N splits, iff M->M^++ splits, iff every system of linear equations over R with constants in M, each equation with finitely many unknowns, is solvable in M when each finite part of it is. The character module A^+ of a right module A is pure-injective, and so are all products and direct summands of pure-injective modules.
as-functor: Predicate; full subcategory of Mod_R closed under products and summands, which contains the injective modules.
why: Finite parts solvable is not enough for every M (truth): the system x-s_n=p^n y_n of 025.pure-submodule has this property in Z_(p) and no solution there.
origin: derived 025.pure-submodule 025.character-module
compute: by theorems: R commutative and M artinian, in particular M finite; not by a search over systems.
engines: none
formal: new from CharacterModule and Submodule.IsPure
needs: 025.pure-submodule 025.character-module 025.split-sequence 025.product 025.is-injective-module
test: ℤ/n and the p-adic integers ℤ_p are pure-injective over ℤ. not: ℤ is (ℤ is pure in the product of all ℤ_p and not a summand).
from: ; standard theory

### 025.uniform-dimension
kind: method
statement: udim(M) is the supremum of n with a direct sum of n nonzero submodules inside M. M is uniform if udim(M)=1. If finite, udim(M)=udim(E(M)) is the number of indecomposable summands of E(M).
as-functor: Core(Mod_R)->N union {infinity}; monotone on monomorphisms, additive on direct sums, not on exact sequences.
why: Infinite values are allowed; the comparison with E(M) needs a finite value because an infinite injective hull need not be a direct sum of indecomposables.
origin: native
compute: finite length over a computable field: length of soc(M). Over a commutative domain it is the rank plus the uniform dimension of the torsion part.
engines: none
formal: new from 025.direct-sum and 025.essential-superfluous
needs: 025.direct-sum 025.essential-superfluous
test: udim(Z^2+Z/6)=4. not: udim(M/N)<=udim(M) (Z->Z/6 has 1 and 2).
from: ; standard theory

### 025.trace-reject
kind: method
statement: For a class X of modules: tr_X(M)=sum of im(f) over f:P->M, P in X; rej_X(M)=intersection of ker(f) over f:M->P. tr_X(R) is a two-sided ideal. P generates M iff tr_P(M)=M; P cogenerates M iff rej_P(M)=0.
as-functor: Mod_R->Mod_R, a subfunctor of the identity each (preradicals); rej_X is a radical, tr_X is idempotent.
why: none
origin: derived 025.image 025.kernel 028.sum 028.intersection
compute: finitely generated Hom(P,M): finite sums and intersections.
engines: QPA: TraceOfModule, RejectOfModule (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib CategoryTheory.Abelian.Preradical (the general notion of a subfunctor of the identity) ; new for tr_X, rej_X and the statements
needs: 025.image 025.kernel 028.sum 028.intersection
test: tr_{Z/2}(Z/12)=6Z/12 and rej_{Z/2}(Z/12)=2Z/12. not: tr_X(M/tr_X(M))=0 always (Z/4, X=Z/2).
from: ; Mathlib, the declaration under formal

### 025.is-projective
kind: method
statement: P is projective iff Hom(P,-) is exact iff maps from P lift along epimorphisms iff every epi onto P splits iff P is a direct summand of some free R^(X) iff there are x_i in P and phi_i in P^* with x=sum phi_i(x)x_i, finite for each x (dual basis).
as-functor: Predicate; subcategory projective-modules-r.
why: Existence of enough projectives needs no hypothesis; "projective implies free" fails over Z/6. "Free implies projective" is the axiom of choice for families indexed by a basis; for finitely generated P no choice is used.
origin: native
compute: P finitely presented over an ELA ring, R commutative: split the cover, a linear system.
engines: QPA: IsProjectiveModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Magma: IsProjective (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html) ; CAP: IsProjective (https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/MethodRecord.gi) ; Singular: isLocallyFree (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: mathlib Module.Projective
needs: 025.hom-left-exact 025.split-sequence 025.free
test: Z/2 is projective over Z/6 and not free. not: Z^N is projective over Z.
from: ; Mathlib, the declaration under formal

### 025.is-injective-module
kind: method
statement: E is injective iff Hom(-,E) is exact iff maps into E extend along monos iff every mono E->M splits iff every linear I->E, I a left ideal, extends to R (Baer).
as-functor: Predicate; subcategory injective-modules-r.
why: Baer's criterion uses all left ideals; over a PID it says E is divisible (truth fails for divisible modules over K[x,y]). Baer's criterion uses Zorn's lemma.
origin: native
compute: finite-dimensional modules over finite-dimensional algebras: finitely many conditions.
engines: QPA: IsInjectiveModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Magma: IsInjective (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html)
formal: mathlib Module.Baer.iff_injective, Module.Injective ; new for exactness of Hom(−,E) as an equivalent form (CategoryTheory.Injective.injective_iff_preservesEpimorphisms_preadditiveYoneda_obj in an abelian category) and for split monomorphisms
needs: 025.hom-left-exact 025.split-sequence
test: Q and Q/Z are injective over Z. not: Z is injective over Z.
from: ; Mathlib, the declaration under formal

### 025.is-flat
kind: method
statement: A left module M is flat iff - tensor_R M is exact iff I tensor_R M->M is injective for every finitely generated right ideal I iff every relation sum r_i x_i=0 comes from x_i=sum a_ij y_j with sum_i r_i a_ij=0 iff M is a filtered colimit of finitely generated free modules.
as-functor: Predicate; subcategory flat-modules-r. Free => projective => flat.
why: Testing finitely generated ideals and finitely presented modules suffices because tensor commutes with filtered colimits (computability of the test); M is arbitrary.
origin: native
compute: M finitely presented: flat iff projective (025.is-projective); over commutative noetherian R test by Fitting ideals.
engines: Singular: isFlat (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; Oscar: is_flat (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl)
formal: mathlib Module.Flat, Module.Flat.iff_rTensor_injective, Module.Flat.tfae_equational_criterion, Module.Flat.iff_preservesFiniteLimits_tensorLeft (commutative R) ; lean-categories LeanCategories.Homological.IsFlatLeftModule (any ring, by exactness) ; new for the criteria over a noncommutative ring and for the colimit form
needs: 025.tensor-right-exact 025.filtered-colimit
test: Q is flat and not projective over Z. not: K[x,y]-module (x,y) is flat (x tensor y-y tensor x≠0).
from: ; Mathlib, the declaration under formal

### 025.free-resolution
kind: method
statement: A projective resolution of M is an exact sequence ...->P_1->P_0->M->0 with P_i projective; free ones exist by iterating 025.canonical-presentation. An injective one 0->M->E^0->E^1->... exists by 025.injective-hull or the character construction. f:M->N lifts to a chain map, unique up to homotopy.
as-functor: Mod_R->K(projective complexes): a functor to the homotopy category, not to complexes, except for the canonical (bar type) resolution which is functorial.
why: No finiteness is needed. The free resolution by canonical presentations needs no choice; lifting f to a chain map chooses preimages of basis elements (axiom of choice for infinite rank).
origin: native
compute: finitely presented over an ELA ring: finitely generated free modules in every degree, computed degree by degree.
engines: Oscar: free_resolution (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/FreeResolutions.jl) ; Macaulay2: freeResolution (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes) ; Singular: res ; Sage: resolution (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fp_graded/module.py) ; QPA: ProjectiveResolution
formal: mathlib CategoryTheory.ProjectiveResolution, CategoryTheory.ProjectiveResolution.lift, CategoryTheory.ProjectiveResolution.liftHomotopy, ModuleCat.projectiveResolution, CategoryTheory.InjectiveResolution, ModuleCat.enoughInjectives
needs: 025.canonical-presentation 025.is-projective 025.injective-hull
test: 0->Z-n->Z->Z/n->0. not: every module has a finite free resolution (K over K[x]/(x^2)).
from: ; Mathlib, the declaration under formal

### 025.syzygy
kind: method
statement: For an epi P->M with P projective, Omega(M)=ker(P->M). Schanuel: for two such epis P,P', K+P'=K'+P. So Omega(M) is defined up to projective summands. Dually the cosyzygy E/M.
as-functor: Functor on the stable category (maps modulo those factoring through projectives), not on Mod_R.
why: none
origin: derived 025.kernel 025.is-projective
compute: kernels over an ELA ring; the Schanuel isomorphism is explicit on P x_M P'.
engines: Oscar: syzygy_module (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; QPA: NthSyzygy (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; SymPy: syzygy_module (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/modules.py)
formal: new from 025.pullback and 025.split-sequence (id 051.schanuel covers the free covers)
needs: 025.kernel 025.is-projective 025.pullback 025.split-sequence
test: Omega(Z/n)=Z from Z->Z/n. not: Omega(M) is determined by M up to isomorphism (0 and Z for M=Z).
from: api:025-A28 leaf:025-r28 ; standard theory

### 025.ext
kind: functor
statement: Ext^n_R(M,N)=H^n(Hom(P,N)) for a projective resolution P of M =H^n(Hom(M,E)) for an injective resolution E of N. Ext^0=Hom. Ext^1(M,N) is the group of extensions 0->N->X->M->0 up to equivalence under Baer sum.
as-functor: Mod_R^op x Mod_R->Ab (to Mod_R for commutative R); right derived functors of Hom. Ext^n(sum M_i,N)=prod, Ext^n(M,prod N_i)=prod.
why: none
origin: native
compute: M finitely presented over a commutative ELA ring, N finitely generated: each degree.
engines: Oscar: ext (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/HomologicalAlgebra.jl) ; Singular: Ext (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; Macaulay2: Ext (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/Ext-doc.m2) ; QPA: ExtOverAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Magma: Ext (https://docs.magma-maths.org/Algebras/BasicAlgebras/modules.html)
formal: mathlib CategoryTheory.Abelian.Ext, CategoryTheory.ProjectiveResolution.extEquivCohomologyClass, CategoryTheory.InjectiveResolution.extEquivCohomologyClass, CategoryTheory.Abelian.Ext.homEquiv₀ ; lean-categories LeanCategories/Homological/Extensions.lean (the extensions of B by A, their equivalence and the Baer sum) ; new for the comparison of Ext^1 with classes of extensions
needs: 025.free-resolution 025.homology 025.hom-group
test: Ext^1_Z(Z/m,Z/n)=Z/gcd(m,n), Ext^1_Z(Z/m,Z)=Z/m. not: Ext^1_Z(Q,Z)=0.
from: api:025-A28 leaf:025-r28 ; Mathlib, the declaration under formal

### 025.ext-long-exact
kind: theorem
statement: For 0->N'->N->N''->0: ...->Ext^n(M,N')->Ext^n(M,N)->Ext^n(M,N'')->Ext^{n+1}(M,N')->... is exact, and likewise contravariantly in the first variable. The connecting map is Yoneda product with the class of the sequence; Ext^*(M,M) is a graded ring.
as-functor: Functor from short exact sequences to long exact sequences; composition Ext^m(N,P) x Ext^n(M,N)->Ext^{m+n}(M,P) is associative and biadditive.
why: none
origin: derived 025.long-exact-homology 025.ext
compute: as 025.ext.
engines: Macaulay2: connectingExtMap, yonedaProduct, yonedaExtension (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes) ; Singular: cup, cupproduct (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: mathlib CategoryTheory.Abelian.Ext.covariantSequence_exact, CategoryTheory.Abelian.Ext.contravariantSequence_exact, CategoryTheory.ShortComplex.ShortExact.extClass, CategoryTheory.Abelian.Ext.comp ; new for the graded ring Ext^*(M,M)
needs: 025.long-exact-homology 025.ext
test: P is projective iff Ext^1(P,-)=0. not: Ext^1(M,R)=0 implies M projective, for all M over all R (R=K[x]/(x^2), M=K).
from: ; Mathlib, the declaration under formal

### 025.tor
kind: functor
statement: Tor_n^R(M,N)=H_n(P tensor_R N) for a projective, or flat, resolution P of the right module M =H_n(M tensor Q) for one of N. Tor_0=tensor.
as-functor: Mod_{R^op} x Mod_R->Ab (to Mod_R for commutative R); left derived functors of tensor, commuting with filtered colimits and direct sums in each variable. Tor^R_n(M,N)=Tor^{R^op}_n(N,M).
why: none
origin: native
compute: finitely presented over an ELA ring, each degree.
engines: Oscar: tor (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/HomologicalAlgebra.jl) ; Singular: Tor (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; Macaulay2: Tor (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/Tor-doc.m2)
formal: mathlib CategoryTheory.Tor (monoidal abelian categories, so commutative R) ; lean-categories LeanCategories.Homological.tor (any ring, by a projective resolution of the right module) ; new for the balance of the two variables, for flat resolutions and for Tor_0
needs: 025.free-resolution 025.homology 025.tensor-right-exact
test: Tor_1^Z(Z/m,Z/n)=Z/gcd(m,n); Tor_1^Z(Q/Z,M)=tors(M). not: Tor_n^R=0 for n>=2 for every commutative R (K over K[x]/(x^2)).
from: api:025-A28 leaf:025-r28 ; Mathlib, the declaration under formal

### 025.tor-long-exact
kind: theorem
statement: For 0->N'->N->N''->0 and a right module M: ...->Tor_1(M,N)->Tor_1(M,N'')->M tensor N'->M tensor N->M tensor N''->0 is exact, natural, and likewise in M. N is flat iff Tor_1(-,N)=0. For flat R->S commutative, S tensor Tor^R(M,N)=Tor^S(S tensor M,S tensor N).
as-functor: Functor from short exact sequences to long exact sequences.
why: Flat base change (truth): R=Z, S=Z/2, M=N=Z/2: Tor_2^S=0 and Tor_1^S=0, while S tensor Tor_1=Z/2.
origin: derived 025.long-exact-homology 025.tor
compute: as 025.tor.
engines: Macaulay2: connectingTorMap, torSymmetry (https://github.com/Macaulay2/M2/tree/master/M2/Macaulay2/packages/Complexes)
formal: new from 025.long-exact-homology ; mathlib CategoryTheory.isZero_Tor_succ_of_projective (vanishing only)
needs: 025.long-exact-homology 025.tor 025.is-flat
test: From 0->Z->Q->Q/Z->0: tors(M)=ker(M->Q tensor M). not: Tor_1(M,N)=0 implies M or N flat (Z/2, Z/3).
from: ; Mathlib, the declaration under formal

### 025.homological-dimensions
kind: method
statement: pd(M)<=n iff Ext^{n+1}(M,-)=0 iff some, equivalently every, n-th syzygy is projective; id(N)<=n iff Ext^{n+1}(-,N)=0; fd(M)<=n iff Tor_{n+1}(-,M)=0. fd<=pd. Left global dimension of R is the supremum of pd, equal to that of id, and to the supremum over cyclic modules R/I.
as-functor: Core(Mod_R)->N union {-infinity, infinity} with pd(0)=-infinity; for a short exact sequence each is bounded by the maximum of the others, up to one.
why: none
origin: native
compute: finitely presented over a commutative noetherian ELA ring: pd<=n is decided by projectivity of the n-th syzygy; pd=infinity is not found by search alone.
engines: Macaulay2: pdim (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/pdim-doc.m2) ; QPA: ProjDimension, InjDimension (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib CategoryTheory.projectiveDimension, CategoryTheory.hasProjectiveDimensionLT_iff, CategoryTheory.injectiveDimension ; lean-categories LeanCategories.Homological.flatDimension, LeanCategories.Homological.leftGlobalDimension, LeanCategories.Homological.injectiveGlobalDimension ; new for the Tor criterion, fd≤pd and the equality of the global dimensions with the supremum over cyclic modules
needs: 025.ext-long-exact 025.tor-long-exact 025.syzygy
test: gl.dim(Z)=1, gl.dim K[x_1..x_n]=n. not: pd(M)=fd(M) (Q over Z: 1 and 0).
from: ; Mathlib, the declaration under formal

### 025.local-cohomology
kind: functor
statement: For an ideal I of commutative R, H^n_I(M)=colim_k Ext^n(R/I^k,M). These are the right derived functors of Gamma_I=H^0_I. For R noetherian H^n_I(M) is the cohomology of the Cech complex on generators of I.
as-functor: Mod_R->Mod_R with long exact sequences.
why: Noetherian (truth) for the comparison with the Cech complex: it needs generators that form a weakly proregular sequence.
origin: derived 025.ext 025.filtered-colimit
compute: each Ext^n(R/I^k,M) is computable; the colimit is seldom finitely generated.
engines: none
formal: mathlib localCohomology (the colimit of Ext over the powers of I), localCohomology.isoOfSameRadical ; new for the right derived functors of Γ_I and for the Čech complex
needs: 025.ext 025.filtered-colimit 025.primary-component
test: H^1_(p)(Z)=Z[1/p]/Z. not: H^n_I(M) is finitely generated for finitely generated M.
from: ; Mathlib, the declaration under formal

### 025.regular-sequence-and-depth
kind: method
statement: x_1..x_n in commutative R is M-regular if x_i is injective on M/(x_1..x_{i-1})M and M≠(x)M. depth_I(M)=inf{n: Ext^n(R/I,M)≠0}; for R noetherian, M finitely generated, IM≠M, it is the length of every maximal M-regular sequence in I. The Koszul complex detects it.
as-functor: depth_I:Core(Mod_R)->N union {infinity}.
why: Noetherian and finite generation (truth): in R=K[x_1,x_2,..]/(x_i^2) every element of I=(x_1,x_2,..) is nilpotent, so regular sequences in I are empty, while Hom(R/I,R)=0.
origin: native
compute: R and M over a computable polynomial ring quotient.
engines: Oscar: depth, is_regular_sequence, koszul_homology (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl) ; Singular: depth, isReg, KoszulHomology (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: mathlib RingTheory.Sequence.IsRegular, RingTheory.Sequence.IsWeaklyRegular, Ideal.depth, Ideal.depth_eq_sSup_length_isRegular ; lean-categories LeanCategories/Homological/KoszulComplex.lean (the Koszul complex) ; new for the equality of the lengths of all maximal sequences and for the Koszul criterion
needs: 025.ext 025.torsion-by-set
test: x,y is K[x,y]-regular, depth 2. not: permuting a regular sequence keeps it regular (x, y(1-x), z(1-x) in K[x,y,z]).
from: ; Mathlib, the declaration under formal

### 025.enumeration-of-elements
kind: functor
statement: Let U(R) and a generating set X of M be enumerated. The finite-support traversal of U(R^(X)), which is 046.finite-support-traversal applied to (X,U(R),0) and carried by 025.free-underlying-cell, composed with the surjection U(R^(X))->U(M), lists U(M): U(M) is listed (listed-sets.image); if equality in M is decidable, it is enumerated by first occurrence (046.image-traversal). No algorithm for modules is involved. For the enumerated set the nth element is 046.nth.
as-functor: Functor over U from modules with enumerated scalars and enumerated generators to listed sets, and to enumerated sets on those with decidable equality.
why: Decidable equality: without it repetitions cannot be removed (computability). Countability is a hypothesis for an N-indexed list: U(Z^N) and every nonzero real vector space are uncountable.
origin: derived 046.finite-support-traversal 025.free-underlying-cell 025.is-generating-family listed-sets.image 046.image-traversal
compute: the listing is total and has repetitions; with decidable equality in M each new element is compared with the earlier ones.
engines: none
formal: new
needs: 046.finite-support-traversal 025.free-underlying-cell 025.is-generating-family listed-sets.image 046.image-traversal 046.nth
test: Q[x] is enumerated from Q and {1,x,x^2,..}. not: a finitely generated module is countable (the reals over themselves).
from: ; derived-operation list, enumeration of module elements

### 025.universe-lift
kind: functor
statement: For universes u≤v the functor from u-small R-modules to v-small ones that keeps the elements. It is fully faithful and exact and preserves u-small limits and colimits; its image are the modules whose underlying set is in bijection with a u-small set. lift(M)⊗lift(N)≅lift(M⊗N) and Hom(lift M,lift N)≅lift Hom(M,N), naturally.
as-functor: Mod_R^u→Mod_R^v; the lift from u to u is isomorphic to the identity and lifts compose.
why: small image: the free module on a v-small set that is not u-small is not a lift (truth).
origin: native
compute: identity on data.
engines: none
formal: mathlib ModuleCat.uliftFunctor, ModuleCat.fullyFaithfulUliftFunctor, ModuleCat.uliftFunctor_map_exact ; new for the image, colimits, tensor products and Hom
needs: 025.linear-map 025.hom-group 025.tensor
test: the lift of ℤ/4⊗ℤ/6 is isomorphic to ℤ/2. not: every module in the larger universe is isomorphic to a lift.
from: ; Mathlib Algebra/Category/ModuleCat/Ulift
