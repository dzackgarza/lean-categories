# finitely-presented-modules-r: Finitely presented modules
objects: modules M for which there is an exact sequence R^m->R^n->M->0; the presentation is not part of the object.
morphisms: all R-linear maps; a full subcategory of Mod_R.
kind: existence
paired-with: finitely-presented-modules-r.with-presentation (chosen presentations, all maps of the modules), equivalent to this category
equality: isomorphism of modules; two presentations of one module are related by finitely-presented-modules-r.change-of-presentation, never by equality of matrices
forgets-to: finitely-presented-modules-r.inclusion to Mod_R; to 058-finitely-generated-modules
parallel-routes: finitely presented -> finitely generated -> Mod_R and finitely presented -> Mod_R: `cell finitely-presented-modules-r.inclusion`, identity components

### finitely-presented-modules-r.from-presentation
kind: constructor
statement: From a linear map d:R^m->R^n the module coker(d) with R^n->coker(d) and its relation submodule im(d).
as-functor: Arr(finitely generated free modules)->this category, essentially surjective, full; f=g on it iff f-g on R^n lifts through d.
why: none
origin: derived 025.cokernel 025.free
compute: total for any computable R; equality of elements needs an ELA ring.
engines: Oscar: cokernel, SubquoModule (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; CAP: AsLeftPresentation (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap) ; Macaulay2: cokernel (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/cokernel-doc.m2) ; Sage: FGP_Module over Z (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py)
formal: mathlib Module.finitePresentation_of_surjective, Module.FinitePresentation.exists_fin (every such module is a quotient of R^n by a finitely generated submodule)
needs: 025.cokernel 025.free
test: (2,0;0,3) gives Z/6. not: K over K[x_1,x_2,..].
from: api:025-A23 leaf:025-r23 ; Mathlib, the declaration under formal

### finitely-presented-modules-r.with-presentation
kind: constructor
statement: Pairs (M, d:R^m->R^n, isomorphism coker d=M). Maps are all R-linear maps of M, so forgetting is an equivalence; keeping only commuting pairs of maps (R^m->R^m',R^n->R^n') is a different category, of which this is a quotient.
as-functor: ->finitely presented modules, equivalence; a presentation is one object in a connected fibre.
why: none
origin: native
compute: total.
engines: Oscar: present_as_cokernel, presentation (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Presentation.jl)
formal: mathlib Module.Presentation (generators and relations of any cardinality) ; lean-categories LeanCategories.Modules.PresentedModule (category with all linear maps, forgetful functor full and faithful) ; new for the restriction to finite presentations and the category of commuting pairs
needs: finitely-presented-modules-r.from-presentation
test: Z/2 as coker(2), and as coker(2,0;0,1). not: the two presentations are isomorphic as arrows.
from: ; standard theory

### finitely-presented-modules-r.inclusion
kind: functor
statement: M|->M, full, faithful; closed under finite direct sums, summands, cokernels, extensions, extension of scalars; closed under kernels iff R is left coherent (025.coherent), and then abelian.
as-functor: this category->Mod_R; preserves finite colimits.
why: Coherent (truth): for R=K[x_1,x_2,..]/(x_1x_i, i>=1), the kernel of x_1:R->R is not finitely generated.
origin: native
compute: cokernels: matrices are concatenated.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.FinitelyPresentedModuleCat
needs: finitely-presented-modules-r.from-presentation 025.cokernel 025.coherent
test: Z/2->Z/4 has cokernel Z/2. not: every finitely generated module is an object.
from: cat:modules:Modules.FinitelyPresented op:modules:Modules.SubcategoryMethods.FinitelyPresented ; standard theory

### finitely-presented-modules-r.lift-to-presentations
kind: method
statement: f:coker d->coker d' lifts to (b:R^n->R^n',a:R^m->R^m') with d'a=b d. b is unique up to adding d'h, h:R^n->R^m'. b descends to a map iff such an a exists.
as-functor: Hom(coker d,coker d')={b: b(im d) in im d'}/{d'h}.
why: none
origin: derived 027.lift
compute: ELA ring for the descent test.
engines: CAP: PresentationMorphism, IsWellDefined (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap) ; Oscar: hom, is_welldefined (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeModuleHom.jl) ; Macaulay2: isWellDefined (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/isWellDefined-doc.m2)
formal: new from Submodule.mapQ and Module.projective_lifting_property
needs: 027.lift finitely-presented-modules-r.from-presentation
test: On Z/4->Z/2: b=1,a=2. not: b is determined by f.
from: api:025-A23 leaf:025-r23 ; Mathlib, the declaration under formal

### finitely-presented-modules-r.change-of-presentation
kind: comparison
statement: coker(d)=coker(d') iff the matrices of d,d' are related by invertible changes on both sides after adding identity blocks and zero columns: d+id+0 equivalent to d'+id+0. Fitting ideals and all functors of coker are invariant.
as-functor: Two objects of Arr with isomorphic cokernels are connected by such moves.
why: none
origin: derived 025.syzygy
compute: simplification removes unit entries.
engines: Oscar: prune_with_map (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Presentation.jl) ; Macaulay2: minimalPresentation (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/minimalPresentation-doc.m2) ; CAP: SimplifyObject (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap)
formal: new from 025.pullback applied to two covers (id 051.schanuel)
needs: finitely-presented-modules-r.with-presentation 025.pullback
test: (2,0;0,1)~(2)~(2,0). not: matrices of equal cokernel have equal size.
from: ; standard theory

### finitely-presented-modules-r.relations-of-any-cover
kind: theorem
statement: If M is finitely presented and R^k->M is any epi (or any epi from a finitely generated module N), its kernel is finitely generated. In 0->M'->M->M''->0: M finitely presented and M' finitely generated imply M'' finitely presented; M' and M'' finitely presented imply M is.
as-functor: Independence of the property from the choice of generators.
why: Finite generation of M' or of N (truth): R^(N)->0 has kernel R^(N), which is not finitely generated.
origin: derived 025.snake-lemma
compute: explicit from one presentation and a comparison of generators.
engines: none
formal: mathlib Module.FinitePresentation.fg_ker, Module.finitePresentation_of_surjective, Module.finitePresentation_of_ker
needs: 025.snake-lemma finitely-presented-modules-r.from-presentation
test: Z^3->Z/2 has finitely generated kernel. not: M'' and M finitely presented imply M' finitely presented for all R.
from: ; Mathlib, the declaration under formal

### finitely-presented-modules-r.hom-commutes
kind: comparison
statement: For M finitely presented: colim_j Hom(M,N_j)=Hom(M,colim N_j) for filtered systems; T^{-1}Hom(M,N)=Hom_{T^{-1}R}(T^{-1}M,T^{-1}N) for commutative R; more generally S tensor Hom(M,N)=Hom_S(S tensor M,S tensor N) for S flat; M tensor prod N_i=prod(M tensor N_i).
as-functor: M is a compact object; the converse of the first and last statements characterizes finite presentation.
why: Finite presentation (truth): M=Q, N=Z, T=Z-0: 0 against Q.
origin: derived 025.hom-from-presentation 025.filtered-colimit
compute: reduces to finite powers of N.
engines: none
formal: mathlib Module.FinitePresentation.linearEquivMap (localisation), Module.FinitePresentation.isBaseChange_map (flat base change, commutative rings) ; new for filtered colimits and for tensor with products
needs: 025.hom-from-presentation 025.filtered-colimit 025.localization 025.extension-monoidal
test: Hom(Z/2,Z) tensor Q=0=Hom(0,Q). not: the first statement holds for M=Z^(N).
from: ; Mathlib, the declaration under formal

### finitely-presented-modules-r.tensor-and-hom-objects
kind: functor
statement: For commutative R, M tensor N is finitely presented if M,N are; Hom(M,N) is finitely presented if R is coherent. So for R coherent the category is closed symmetric monoidal abelian.
as-functor: Restriction of 025.tensor and 025.hom-module.
why: Coherent (truth) for Hom: Hom(R/(x_1),R) in the ring of finitely-presented-modules-r.inclusion is Ann(x_1), not finitely generated.
origin: derived 025.tensor-presentation 025.hom-from-presentation
compute: commutative ELA ring.
engines: CAP: category of left presentations with TensorProductOnObjects, InternalHomOnObjects (https://github.com/homalg-project/CAP_project/tree/master/ModulePresentationsForCAP/gap) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Tensor.jl), hom (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Hom_and_ext.jl)
formal: mathlib Module.FinitePresentation
needs: 025.tensor-presentation 025.hom-from-presentation finitely-presented-modules-r.inclusion
test: Z/4 tensor Z/6=Z/2. not: this needs R to be a PID.
from: ; Mathlib, the declaration under formal

### finitely-presented-modules-r.stable-hom
kind: functor
statement: P(M,N)=maps factoring through a projective module = image of M^* tensor N->Hom(M,N) for M finitely generated. Hom-underline(M,N)=Hom(M,N)/P(M,N).
as-functor: Stable category: quotient of this category by the ideal P; Omega and Tr act on it.
why: M finitely generated lets a map through a projective pass through a finitely generated free module (truth): id of R^(N) is not in the image of M^* tensor M.
origin: derived 025.hom-tensor-comparison
compute: image of a map of finitely presented modules, commutative ELA ring or finite-dimensional algebra.
engines: QPA: HomFactoringThroughProjOverAlgebra, EndModuloProjOverAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: new from 025.hom-tensor-comparison
needs: 025.hom-tensor-comparison 025.is-projective finitely-presented-modules-r.from-presentation
test: Hom-underline(Z/2,Z/2)=Z/2 over Z. not: it is nonzero for M projective.
from: ; standard theory

### finitely-presented-modules-r.transpose
kind: functor
statement: Tr(M)=coker(d^*:(R^n)^*->(R^m)^*), a right module, defined up to projective summands; Tr Tr M=M stably. 0->Ext^1(Tr M,R)->M->M^**->Ext^2(Tr M,R)->0 is exact.
as-functor: Contravariant equivalence of stable categories of left and right finitely presented modules.
why: Finitely presented (truth): d must be a map of finitely generated free modules for d^** =d.
origin: derived 025.dual-map 025.cokernel
compute: transposition of a matrix of d for chosen bases; any computable R.
engines: QPA: TransposeOfModule (https://github.com/gap-packages/qpa/blob/master/lib/functors.gd)
formal: new from 025.dual-map and finitely-presented-modules-r.stable-hom
needs: 025.dual-map 025.cokernel 025.double-dual 025.ext finitely-presented-modules-r.stable-hom
test: Tr(Z/n)=Z/n, and the sequence gives ker(M->M^**)=Ext^1(Tr M,Z)=tors M. not: Tr is a functor on modules.
from: ; standard theory

### finitely-presented-modules-r.subquotient-form
kind: comparison
statement: Over a left coherent ring finitely presented modules are the modules (im g+im r)/im r for g:R^a->R^n, r:R^b->R^n; and conversely each such module is presented by the syzygies of g modulo r.
as-functor: The functor from pairs (g,r) to this category; the ambient R^n and g are data (048.subquotient).
why: Coherent (truth): otherwise the syzygies need not be finitely generated.
origin: derived 048.subquotient 025.kernel
compute: ELA ring.
engines: Oscar: SubquoModule (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: subquotient (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/subquotient-doc.m2)
formal: new from 048.subquotient
needs: 048.subquotient 025.kernel finitely-presented-modules-r.from-presentation
test: g=(2),r=(6) over Z: 2Z/6Z=Z/3. not: equality of modules is equality of (g,r).
from: ; standard theory

