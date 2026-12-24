# filtered-algebras: I-filtered associative unital R-algebras, I a linearly ordered commutative monoid
objects: an algebra A with a filtration F of the module A, F_iF_j⊆F_{i+j}, 1∈F_0; equivalently a monoid in (FilMod_R^I,⊗)
morphisms: algebra maps with f(F_i)⊆F_i
kind: chosen (the filtration is data)
paired-with: none
equality: as in 079
forgets-to: filtered-algebras.forget-to-algebras filtered-algebras.forget-to-filtered-modules
parallel-routes: FilAlg→Ass_R→Mod_R and FilAlg→FilMod_R→Mod_R: cell filtered-algebras.module-cell (identities)

### filtered-algebras.object
kind: constructor
statement: The data of the header. From generators a_s with degrees d_s: F_i=span of words a_{s₁}⋯a_{s_n} with Σd_{s_j}≤i. F_0 is a subalgebra, F_i an F_0-bimodule.
as-functor: Mon(FilMod_R^I).
why: none
origin: native
compute: from a normal form compatible with degree
engines: Sage: degree_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_algebras_with_basis.py)
formal: mathlib IsRingFiltration ; new for the filtration by degrees of generators
needs: 079.object 075.from-central-map
test: Weyl algebra with |x|=|∂|=1 ; not: F_n=words of length exactly n is a filtration
from: cat:filtered_algebras:FilteredAlgebras cat:filtered_algebras_with_basis:FilteredAlgebrasWithBasis; Mathlib/RingTheory/FilteredAlgebra/Basic.lean

### filtered-algebras.forget-to-algebras
kind: functor
statement: (A,F)↦A.
as-functor: FilAlg_R^I→Ass_R, faithful, not conservative.
why: none
origin: native
compute: identity on data
engines: none
formal: new functor (IsRingFiltration is a predicate on a family of subsets, no category exists)
needs: filtered-algebras.object 075.hom
test: U(𝔤) with PBW filtration forgets to U(𝔤) ; not: a bijective filtered algebra map is a filtered isomorphism
from: survey

### filtered-algebras.forget-to-filtered-modules
kind: functor
statement: (A,F)↦the module A with F.
as-functor: FilAlg_R^I→FilMod_R^I.
why: none
origin: native
compute: identity on data
engines: none
formal: new functor (IsRingFiltration.toIsFiltration forgets the product)
needs: filtered-algebras.object 079.object
test: for R[x], F_n has rank n+1 ; not: it is full
from: survey

### filtered-algebras.module-cell
kind: cell
statement: 075.forget-to-modules∘filtered-algebras.forget-to-algebras=079.forget-to-modules∘filtered-algebras.forget-to-filtered-modules, identity components.
as-functor: natural isomorphism.
why: none
origin: native
compute: identity
engines: none
formal: new from the common carrier
needs: filtered-algebras.forget-to-algebras filtered-algebras.forget-to-filtered-modules 075.forget-to-modules 079.forget-to-modules
test: xy−yx is the same element on both routes ; not: the cell passes to symbols
from: survey

### filtered-algebras.associated-graded-algebra
kind: functor
statement: gr(A) with σ_i(a)σ_j(b)=σ_{i+j}(ab), a graded algebra. If gr(A) is a domain then A is a domain (F exhaustive, separated, discrete); then ord(ab)=ord(a)+ord(b).
as-functor: gr:FilAlg_R^I→GrAlg_R^I, over gr:FilMod→GrMod.
why: exhaustive and ∩F_i=0 for the transfer of domains: nonzero elements need a nonzero symbol
origin: native
compute: leading terms of a normal form
engines: Sage: AssociatedGradedAlgebra, graded_algebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/associated_graded.py)
formal: new from Submodule.mapQ and GradedAlgebra ; lean-categories Ideal.AssociatedGradedRing (the filtration by powers of an ideal of a commutative ring)
needs: filtered-algebras.object 079.associated-graded graded-algebras.object
test: gr(Weyl)=k[x,ξ] ; not: σ(a)σ(b)=σ(ab) always (A=k[x]/(x²−1), F_0=k, F_1=A: σ(x)²=0 in degree 2, σ(x²)=σ(1)=1)
from: cap:algebras.associated-graded op:filtered_algebras:FilteredAlgebras.ParentMethods.graded_algebra op:filtered_algebras_with_basis:FilteredAlgebrasWithBasis.ParentMethods.graded_algebra op:graded_algebras:GradedAlgebras.ParentMethods.graded_algebra op:graded_algebras_with_basis:GradedAlgebrasWithBasis.ParentMethods.graded_algebra

### filtered-algebras.gr-of-graded
kind: cell
statement: For a graded algebra B with its filtration Fil(B)_i=⊕_{j≤i}B_j: gr(Fil(B))≅B as graded algebras, b_i↦σ_i(b_i).
as-functor: natural isomorphism gr∘Fil≅id on GrAlg_R^I.
why: none
origin: native
compute: identity on homogeneous elements
engines: Sage: graded_algebra (https://github.com/sagemath/sage/blob/develop/src/sage/categories/graded_algebras_with_basis.py)
formal: new from DirectSum
needs: filtered-algebras.associated-graded-algebra 079.filtration-from-grading
test: gr(k[x])=k[x] ; not: Fil(gr A)≅A as algebras for filtered A (Weyl algebra)
from: op:graded_algebras:GradedAlgebras.ParentMethods.graded_algebra op:graded_algebras_with_basis:GradedAlgebrasWithBasis.ParentMethods.graded_algebra

### filtered-algebras.graded-conversion
kind: method
statement: For a filtered basis (b_s): the linear isomorphism φ:gr(A)→A, σ(b_s)↦b_s, and its inverse; projection p_i:A→gr_i, Σr_sb_s↦Σ_{d_s=i}r_sσ(b_s). φ is a module splitting (079.splitting), depends on the basis, and is an algebra map only if structure constants are homogeneous.
as-functor: for a filtered algebra map f between based filtered algebras: gr(f)=p_i∘f∘φ in degree i.
why: none
origin: derived filtered-algebras.forget-to-filtered-modules 079.splitting
compute: relabelling of basis elements
engines: Sage: from_graded_conversion, to_graded_conversion, projection, induced_graded_map (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_algebras_with_basis.py)
formal: new from Module.Basis.constr on a filtered basis
needs: filtered-algebras.forget-to-filtered-modules 079.splitting 079.filtered-basis
test: symmetrization Sym(𝔤)→U(𝔤) in characteristic 0 is another splitting ; not: φ(uv)=φ(u)φ(v)
from: op:filtered_algebras_with_basis:FilteredAlgebrasWithBasis.ParentMethods.from_graded_conversion op:filtered_algebras_with_basis:FilteredAlgebrasWithBasis.ParentMethods.to_graded_conversion op:filtered_algebras_with_basis:FilteredAlgebrasWithBasis.ParentMethods.projection op:filtered_algebras_with_basis:FilteredAlgebrasWithBasis.ParentMethods.induced_graded_map

### filtered-algebras.symbols-of-ideal
kind: theorem
statement: For ideals: gr(A/J)=gr(A)/gr(J), gr(J)=⊕(J∩F_i)/(J∩F_{<i}) the ideal of symbols. gr(J) contains, and in general is larger than, the ideal generated by symbols of generators of J.
as-functor: gr on quotients with induced filtration.
why: none
origin: native
compute: a Gröbner (standard) basis for the filtration is a set of generators of J whose symbols generate gr(J)
engines: Singular: bfctIdeal (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/dmodapp.lib)
formal: new from Submodule.map on graded pieces
needs: filtered-algebras.associated-graded-algebra 079.induced-filtrations 075.groebner-basis
test: J=(x²−y,x³) in k[x,y], |x|=|y|=1: gr contains y² and xy ; not: symbols of any generators generate gr(J)
from: cap:algebras.associated-graded

### filtered-algebras.rees-algebra
kind: functor
statement: Rees(A)=⊕F_it^i⊆A[t,t⁻¹], central t of degree 1, Rees/t≅gr A, Rees/(t−1)≅A (I=ℕ or ℤ, F exhaustive). For an ideal J of commutative B: ⊕J^nt^n is the case F_{−n}=J^n.
as-functor: FilAlg→graded R[t]-algebras; a deformation of gr(A) to A over R[t].
why: exhaustive as in 079.rees-module
origin: native
compute: generators a_st^{d_s}, t with homogenized relations
engines: Oscar: rees_algebra (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/ReesAlgebra.jl)
formal: mathlib reesAlgebra (the case F_{−n}=J^n of an ideal of a commutative ring, only the powers t^n with n≥0) ; new for filtered algebras and the two specialisations
needs: filtered-algebras.object 079.rees-module graded-algebras.object
test: homogenized Weyl algebra ∂x−x∂=t² for |x|=|∂|=1 ; not: t is a zero divisor in Rees(A)
from: survey; Mathlib/RingTheory/ReesAlgebra.lean

### filtered-algebras.transfer-from-gr
kind: theorem
statement: Let F be ℕ-indexed and exhaustive. If gr(A) is left noetherian, so is A; if gr(A) is generated by symbols σ(a_s), A is generated by F_0 and the a_s; if gr(A) is a domain, so is A; gl.dim A≤gl.dim gr(A).
as-functor: properties pulled back along gr.
why: ℕ-indexed: for ℤ-filtrations with ∩F_i≠0 all statements fail (F_i=A for all i, gr=0)
origin: native
compute: certificates from gr
engines: none
formal: new from 079.gr-detects
needs: filtered-algebras.associated-graded-algebra 079.gr-detects
test: U(𝔤) for dim 𝔤<∞ is noetherian as gr=Sym(𝔤) ; not: A noetherian implies gr(A) noetherian for every filtration
from: survey; McConnell–Robson

### filtered-algebras.filtered-modules-over
kind: functor
statement: FilMod_A: A-modules M with filtration, F_iA·F_jM⊆F_{i+j}M; gr(M) is a graded gr(A)-module. A filtration is good if Rees(M) is finitely generated over Rees(A), for ℕ-filtrations equivalently gr(M) finitely generated over gr(A) when bounded below. Two good filtrations are commensurable.
as-functor: gr:FilMod_A→GrMod_{gr A}.
why: bounded below for the criterion by gr(M)
origin: native
compute: from generators m_j in degree e_j
engines: none
formal: mathlib IsModuleFiltration
needs: filtered-algebras.associated-graded-algebra 079.rees-module 078.modules-over-graded-ring
test: characteristic variety of a D-module: support of gr(M) ; not: every filtration on a finitely generated module is good
from: survey; Bernstein

### filtered-algebras.universal-filtration-quotient
kind: universal
statement: Given a graded algebra G=T(V)/(R) quadratic and a nonhomogeneous deformation A=T(V)/(r−α(r)−β(r)), α:R→V, β:R→k, there is a surjection G→gr(A); if G is Koszul over a field it is an isomorphism iff the degree 3 conditions on (α,β) hold (PBW theorem).
as-functor: counit-type map G→gr(A).
why: Koszul: for non-Koszul G higher degree conditions occur; field for the Koszul resolution
origin: native
compute: finite linear algebra on R⊗V∩V⊗R
engines: none
formal: new from filtered-algebras.associated-graded-algebra and graded-algebras.koszul-quadratic
needs: filtered-algebras.associated-graded-algebra graded-algebras.koszul-quadratic
test: relations xy−yx=[x,y] with the Jacobi identity give U(𝔤) and gr=Sym(𝔤) ; not: every α gives gr(A)=G (a non-Jacobi bracket collapses)
from: survey; Braverman–Gaitsgory
