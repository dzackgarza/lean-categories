# 084-group-modules: representations of a group G (any group, or monoid where stated) on modules over a commutative ring R
objects: an R-module V with a homomorphism ρ:G→Aut_R(V); equivalently a functor BG→Mod_R, or a left R[G]-module. No finiteness on G, V or R
morphisms: R-linear f with f(gv)=gf(v)
kind: both-none
paired-with: none
equality: elements in V; morphisms on generators of V; isomorphism of representations separate, and coarser than equality of matrices
forgets-to: 084.forget-to-modules 084.forget-to-g-sets
parallel-routes: Rep→Mod_R→Sets and Rep→GSet→Sets: cell 084.underlying-set-cell (identities)

### 084.object
kind: constructor
statement: The data of the header. From a presentation G=⟨S|T⟩: automorphisms ρ(s) satisfying the relations of T. For a monoid G: ρ:G→End_R(V).
as-functor: Rep_R(G)=Fun(BG,Mod_R).
why: none
origin: native
compute: relations of the presentation checked as matrix identities
engines: GAP: GModuleByMats (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd) ; Oscar: gmodule (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/Cohomology.jl) ; Hecke: Amodule (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/ModAlgAss.jl) ; Sage: Representation (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py)
formal: mathlib Representation, Rep
needs: 013.homomorphism 025.endomorphism-ring
test: G=ℤ/2, V=R, ρ(σ)=−1 ; not: ρ(s) may be any matrices for the generators s of a presentation with relations
from: m:based:NaturalMatrixRepresentation m:based:ReflectionRepresentation m:based:Representation m:based:Representation_abstract m:based:SignRepresentationCoxeterGroup m:based:SignRepresentationMatrixGroup m:based:SignRepresentationPermgroup m:based:SignRepresentation_abstract m:based:product_by_coercion m:based:semigroup m:based:semigroup_algebra api:084-A01 leaf:084-r01; Mathlib/RepresentationTheory/Basic.lean

### 084.hom
kind: map
statement: Hom_G(V,W)⊆Hom_R(V,W), an R-module; =Hom_R(V,W)^G for (gf)(v)=gf(g^{-1}v). Kernels, cokernels, images, limits, colimits on underlying modules; Rep_R(G) is abelian. Subrepresentations are G-stable submodules; quotient representations.
as-functor: Hom_G bifunctor to Mod_R.
why: none
origin: native
compute: linear system ρ_W(s)f=fρ_V(s) over generators s
engines: GAP: MTX (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd) ; Hecke: basis_of_hom (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/ModAlgAss.jl) ; Oscar: ghom (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GModule.jl)
formal: mathlib Representation.IntertwiningMap, Representation.invariantsEquivIntertwiningMap (Hom_R(V,W)^G), Subrepresentation, Subrepresentation.quotient, Rep.instAbelian
needs: 084.object 025.linear-map 025.kernel
test: Hom_G(R[G],V)≅V ; not: every linear map between representations is equivariant
from: api:084-A01 leaf:084-r01

### 084.group-algebra-modules
kind: comparison
statement: Rep_R(G)≅R[G]-Mod, (Σr_gg)v=Σr_gρ(g)v; identity on carriers.
as-functor: isomorphism of categories, natural in G and R (076.group-algebra).
why: none
origin: native
compute: the action of generators determines the R[G]-action
engines: Sage: Representation (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py) ; GAP: LeftAlgebraModule (https://github.com/gap-system/gap/blob/master/lib/algrep.gd) ; Hecke: Amodule (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/ModAlgAss.jl)
formal: mathlib Representation.asAlgebraHom, Rep.equivalenceModuleMonoidAlgebra
needs: 084.object 076.group-algebra 025.from-action
test: regular representation = left regular module ; not: the tensor product of representations is ⊗ over R[G]
from: m:based:RegularRepresentation op:semigroups:Semigroups.Algebras.ParentMethods.regular_representation op:semigroups:Semigroups.Algebras.ParentMethods.representation op:semigroups:Semigroups.ParentMethods.representation api:084-A01; Mathlib/RepresentationTheory/Rep/Iso.lean

### 084.forget-to-modules
kind: functor
statement: (V,ρ)↦V. Left adjoint V↦R[G]⊗V, right adjoint V↦Map(G,V); exact, faithful, conservative. It is evaluation of functors on BG at the point, and restriction along 1→G.
as-functor: Rep_R(G)→Mod_R.
why: none
origin: derived 084.group-algebra-modules 025.restriction-of-scalars
compute: identity on data
engines: none
formal: mathlib Rep.equivalenceModuleMonoidAlgebra (composed with restriction of scalars)
needs: 084.object 084.group-algebra-modules 025.from-action 025.restriction-of-scalars
test: the sign and trivial representations have the same image ; not: it is full
from: api:084-A01 leaf:084-r01

### 084.forget-to-g-sets
kind: functor
statement: (V,ρ)↦the G-set V; left adjoint the permutation module R^{(X)}, g·e_x=e_{gx}.
as-functor: Rep_R(G)→GSet (074); left adjoint GSet→Rep_R(G), sends ⨿ to ⊕ and × to ⊗.
why: none
origin: native
compute: from the action table of X
engines: GAP: PermutationGModule (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd) ; Oscar: natural_gmodule (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GModule.jl)
formal: mathlib Representation.ofMulAction, Rep.linearization
needs: 084.object 074.g-set
test: R^{(G)}=R[G] for left translation ; not: X≇Y implies R^{(X)}≇R^{(Y)}
from: api:084-A01

### 084.underlying-set-cell
kind: cell
statement: The two routes Rep→Mod_R→Sets and Rep→GSet→Sets agree by identity components.
as-functor: natural isomorphism.
why: none
origin: native
compute: identity
engines: none
formal: new from the common carrier
needs: 084.forget-to-modules 084.forget-to-g-sets 025.forget-to-sets
test: v∈V is one element on both routes ; not: the cell acts by some g∈G (not natural unless g central and never the identity cell)
from: survey

### 084.trivial-representation
kind: functor
statement: Triv(M)=M with gm=m: composition BG→pt→Mod_R. For a linear character χ:G→R^×: R_χ, g·1=χ(g).
as-functor: Triv:Mod_R→Rep_R(G), fully faithful, symmetric monoidal; χ↦R_χ is a homomorphism from Hom(G,R^×) to the ⊗-invertible objects.
why: none
origin: native
compute: direct
engines: GAP: TrivialGModule (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd) ; Oscar: trivial_gmodule (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GModule.jl)
formal: mathlib Representation.trivial, Rep.trivial
needs: 084.object
test: unit R of ⊗; the sign of S_n is R_χ with χ=sgn ; not: every rank 1 representation is trivial
from: m:based:TrivialRepresentation m:groups:trivial_character op:semigroups:Semigroups.Algebras.ParentMethods.trivial_representation op:semigroups:Semigroups.ParentMethods.trivial_representation api:084-A02

### 084.invariants
kind: functor
statement: V^G={v:gv=v ∀g}=lim_{BG}V=Hom_G(R,V); right adjoint to Triv. Twisted by a linear character χ: {v:gv=χ(g)v}=Hom_G(R_χ,V)=(R_{χ^{-1}}⊗V)^G. For G=⟨S⟩: ∩_{s∈S}ker(ρ(s)−1). Left exact, commutes with products and, for G finitely generated, filtered colimits.
as-functor: (−)^G:Rep_R(G)→Mod_R.
why: finitely generated for filtered colimits: for G=∪G_n=ℤ^{(ℕ)}, G_n=ℤ^n, V_n=R[G/G_n] has V_n^G=0 and colim V_n=R
origin: native
compute: kernel of a finite block matrix when S is finite and V effective
engines: Sage: invariant_module, twisted_invariant_module (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py) ; Oscar: H_zero (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/Cohomology.jl)
formal: mathlib Rep.invariantsFunctor, Rep.invariantsAdjunction, Representation.invariants_eq_inter ; new for the twist by χ, the reduction to generators and filtered colimits
needs: 084.trivial-representation 084.hom 025.kernel
test: R[G]^G=R·Σg for G finite, 0 for G infinite ; not: right exact (R=𝔽₂, G=ℤ/2, 𝔽₂[G]→𝔽₂)
from: op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ParentMethods.invariant_module m:based:FiniteDimensionalInvariantModule m:based:invariant_module api:084-A02 leaf:084-r02; Mathlib/RepresentationTheory/Invariants.lean

### 084.coinvariants
kind: functor
statement: V_G=V/⟨gv−v⟩=colim_{BG}V=R⊗_{R[G]}V, left adjoint to Triv; right exact. Norm map N:V_G→V^G, [v]↦Σgv, for G finite; its kernel and cokernel are killed by |G|.
as-functor: (−)_G:Rep_R(G)→Mod_R; N natural transformation.
why: G finite for N: the sum
origin: native
compute: cokernel of the matrices ρ(s)−1
engines: none
formal: mathlib Representation.Coinvariants, Rep.coinvariantsFunctor, Rep.coinvariantsAdjunction
needs: 084.trivial-representation 025.cokernel
test: R[G]_G=R ; not: V_G≅V^G (sign representation of ℤ/2 over ℤ: ℤ/2 and 0)
from: api:084-A02 leaf:084-r02; Mathlib/RepresentationTheory/Coinvariants.lean

### 084.tensor
kind: functor
statement: V⊗W=V⊗_RW with g(v⊗w)=gv⊗gw, unit R trivial, associator, unitors and plain swap of 025. V⊗R[G]≅V_{triv}⊗R[G] by v⊗g↦g^{-1}v⊗g.
as-functor: symmetric monoidal structure on Rep_R(G), from Δ:R[G]→R[G]⊗R[G]; 084.forget-to-modules strong symmetric monoidal.
why: none
origin: derived 076.group-algebra 076.modules-monoidal
compute: Kronecker products of generator matrices
engines: GAP: TensorProductGModule (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/Cohomology.jl) ; Sage: tensor (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py)
formal: mathlib Representation.tprod
needs: 084.object 025.tensor 076.modules-monoidal 076.group-algebra
test: sgn⊗sgn=R ; not: V⊗_{R[G]}W is defined for two left modules
from: m:based:Representation_Tensor api:084-A02

### 084.hom-and-dual
kind: functor
statement: Hom_R(V,W) with (gf)(v)=gf(g^{-1}v), V^∨=Hom_R(V,R). Hom_G(U⊗V,W)≅Hom_G(U,Hom_R(V,W)). V^∨⊗W→Hom_R(V,W) is an isomorphism if V is finitely generated projective.
as-functor: closed structure; duality Rep^op→Rep.
why: finitely generated projective: V=W=R^{(ℕ)}, R≠0; G a group, not only a monoid: g^{-1} in the action
origin: native
compute: inverse transpose matrices
engines: GAP: DualGModule (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd) ; Oscar: dual (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GModule.jl)
formal: mathlib Representation.linHom, Representation.dual, FDRep.dualTensorIsoLinHom
needs: 084.tensor 025.hom-module 025.dual
test: Hom_R(V,W)^G=Hom_G(V,W) ; not: V^∨≅V for all V (nontrivial character of ℤ/3)
from: api:084-A02

### 084.direct-sums
kind: universal
statement: Products and sums of any families on underlying modules. External tensor V⊠W∈Rep(G×H).
as-functor: limits, colimits of Rep_R(G); ⊠:Rep(G)×Rep(H)→Rep(G×H).
why: none
origin: native
compute: block matrices
engines: GAP: DirectSumGModule (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd) ; Oscar: direct_sum (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/Cohomology.jl)
formal: mathlib Representation.directSum, Representation.prod, Rep.instAbelian ; new for the external tensor product V⊠W
needs: 084.object 025.direct-sum
test: R[G×H]=R[G]⊠R[H] ; not: every representation of G×H is V⊠W
from: api:084-A01

### 084.schur-functors
kind: functor
statement: Polynomial functors applied to V: Λ^nV, Sym^nV, Γ^nV, V^{⊗n} with S_n-action commuting with G; Schur functor S_λ(V)=im of Young symmetrizer, for general R by the definition of Akin–Buchsbaum–Weyman; det V=Λ^{top}V for V of constant finite rank.
as-functor: each a functor Rep_R(G)→Rep_R(G) induced from Mod_R→Mod_R.
why: |S_n| invertible for V^{⊗n}=⊕S_λ(V)⊗Specht_λ
origin: native
compute: on bases by tableaux
engines: Sage: exterior_power, symmetric_power, schur_functor (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py) ; GAP: WedgeGModule (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd)
formal: mathlib exteriorPower.map
needs: 084.tensor 025.exterior-power
test: Λ²(k²)=det ; not: Sym²(V)⊕Λ²(V)≅V⊗V over 𝔽₂ as representations for all V (S₃ on 𝔽₂²: V⊗V is projective, Λ²V trivial is not)
from: m:based:Representation_Exterior m:based:Representation_ExteriorAlgebra m:based:Representation_Symmetric m:based:SchurFunctorRepresentation m:based:schur_functor api:084-A02

### 084.restriction
kind: functor
statement: For φ:H→G, res_φ(V,ρ)=(V,ρφ); exact, symmetric monoidal, res_{φψ}=res_ψres_φ. Inflation for φ surjective is fully faithful. Conjugation c_g:res_{c_g}V≅V by ρ(g).
as-functor: res:Grp^op→Cat, strict; 2-functorial on conjugations.
why: none
origin: derived 084.group-algebra-modules 025.restriction-of-scalars
compute: matrices of φ(h) as words in generators
engines: GAP: RestrictedClassFunction (https://github.com/gap-system/gap/blob/master/lib/ctblfuns.gd) ; Oscar: restrict (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/Cohomology.jl)
formal: mathlib Rep.res, Rep.resFunctor ; new for inflation being fully faithful and for the conjugation cells
needs: 084.group-algebra-modules 013.homomorphism 025.restriction-of-scalars
test: restricting R[G] to H of index n gives R[H]^n ; not: restriction to a subgroup is full
from: api:084-A03 leaf:084-r03

### 084.induction
kind: functor
statement: For φ:H→G: ind_φV=R[G]⊗_{R[H]}V left adjoint to res_φ; for H≤G, ind V=⊕_{gH}gV, any index. For φ surjective with kernel K: ind=V_K.
as-functor: ind_φ⊣res_φ; ind_{φψ}≅ind_φind_ψ (2-cell).
why: none
origin: derived 084.group-algebra-modules 025.extension-of-scalars
compute: monomial block matrices from a transversal when the index is finite
engines: GAP: InducedGModule (https://github.com/gap-system/gap/blob/master/lib/meataxe.gd) ; Oscar: induce (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/Cohomology.jl) ; GAP: InducedClassFunction (https://github.com/gap-system/gap/blob/master/lib/ctblfuns.gd)
formal: mathlib Representation.ind, Rep.indFunctor, Rep.indResAdjunction
needs: 084.restriction 084.group-algebra-modules 025.extension-of-scalars
test: ind_1^G R=R[G] ; not: ind is defined only for finite index
from: api:084-A03 leaf:084-r03; Mathlib/RepresentationTheory/Induced.lean

### 084.coinduction
kind: functor
statement: coind_φV=Hom_{R[H]}(R[G],V)={f:G→V:f(φ(h)g)=hf(g)}, (g'f)(g)=f(gg'), right adjoint to res_φ. For φ surjective: V^K.
as-functor: res_φ⊣coind_φ; ind→coind natural for H≤G, an isomorphism if [G:H]<∞.
why: finite index for ind≅coind: R[ℤ]=⊕R versus ΠR for H=1
origin: native
compute: as for induction when the index is finite
engines: none
formal: mathlib Representation.coind, Rep.coindFunctor, Rep.resCoindAdjunction, Rep.indCoindNatIso
needs: 084.restriction 084.induction
test: coind_1^G R=Map(G,R) ; not: ind≅coind for infinite index
from: api:084-A03 leaf:084-r03; Mathlib/RepresentationTheory/FiniteIndex.lean

### 084.projection-formula-mackey
kind: theorem
statement: ind_H^G(V⊗res W)≅ind V⊗W, any H≤G. Mackey: res_K ind_H^GV≅⊕_{KgH}ind_{K∩gHg^{-1}}^K(c_g^*V|), any subgroups, sum over all double cosets.
as-functor: natural isomorphisms; Mackey is Beck–Chevalley for the homotopy fibre product of BK→BG←BH.
why: none
origin: native
compute: double coset representatives when finite in number
engines: GAP: DoubleCosetRepsAndSizes (https://github.com/gap-system/gap/blob/master/lib/ctblgrp.gi) ; GAP: InducedClassFunction, RestrictedClassFunction (https://github.com/gap-system/gap/blob/master/lib/ctblfuns.gd)
formal: new from Rep.ind and DoubleCoset.Quotient
needs: 084.induction 084.restriction 084.tensor
test: K=H normal: res ind V=⊕_{G/H}c_g^*V ; not: the double coset space must be finite
from: api:084-A03 leaf:084-r03

### 084.schur-lemma
kind: theorem
statement: V simple in Rep_R(G) ⇒ End_G(V) is a division ring; V,W simple nonisomorphic ⇒Hom_G(V,W)=0. If R=k is an algebraically closed field and dim V<∞ then End_G(V)=k. V is absolutely simple if End_G(V)=k and V simple of finite dimension.
as-functor: the decision Hom_G(V,W)=0 or an isomorphism, invariant under isomorphism of V, W.
why: dim V<∞ (or dim V<|k|): k(x) as a representation of the group k(x)^× over k has End=k(x); algebraically closed: ℝ² with ℤ/3 has End=ℂ
origin: derived 084.group-algebra-modules 025.schur-lemma
compute: nullspace for Hom_G
engines: Hecke: is_absolutely_irreducible (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/ModAlgAss.jl) ; GAP: MTX.IsAbsolutelyIrreducible (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi)
formal: mathlib Module.End.instDivisionRing, LinearMap.bijective_or_eq_zero (over R[G]), CategoryTheory.finrank_endomorphism_simple_eq_one, FDRep.finrank_hom_simple_simple
needs: 084.hom 084.group-algebra-modules 025.schur-lemma
test: End_{S₃}(k²)=k, char k≠3 ; not: End=k for every simple V
from: api:084-A04 leaf:084-r04

### 084.irreducible-and-semisimple
kind: decision
statement: V simple: V≠0 with no proper nonzero subrepresentations; semisimple: sum (equivalently direct sum) of simple ones, equivalently every subrepresentation has a complement. Socle=sum of simple submodules, radical=intersection of maximal ones. R is any commutative ring; for simple V, 𝔭=Ann_R(V) is prime and V is a vector space over Frac(R/𝔭); 𝔭 is maximal if G is finite.
as-functor: full subcategories; semisimple closed under sub, quotient, direct sums, not extensions or ⊗ in positive characteristic.
why: G finite for 𝔭 maximal: ℚ is a simple ℤ[ℚ^×]-module with 𝔭=0
origin: native
compute: over finite fields and number fields: MeatAxe for finite dimensional V
engines: GAP: MTX.IsIrreducible (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi) ; Hecke: is_irreducible (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/ModAlgAss.jl) ; Hecke: meataxe (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl) ; Hecke: is_semisimple (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; Oscar: is_irreducible (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GModule.jl) ; Sage: is_irreducible, composition_factors, composition_series (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py)
formal: mathlib Representation.IsIrreducible, Representation.irreducible_iff_isSimpleModule_asModule (field), Representation.IsSemisimpleRepresentation, sSup_simples_eq_top_iff_isSemisimpleModule ; new for the socle functor and the annihilator of a simple V
needs: 084.hom
test: 𝔽_p[ℤ/p] is indecomposable, not semisimple ; not: indecomposable implies simple
from: m:based:QuotientRepresentation m:based:Subrepresentation m:based:composition_factors m:based:composition_series m:based:find_subrepresentation m:based:quotient_representation m:based:subrepresentation api:084-A04 leaf:084-r04; Mathlib/RepresentationTheory/Semisimple.lean

### 084.maschke
kind: theorem
statement: Let G be finite with |G|∈R^×. Then a sequence in Rep_R(G) which splits over R splits over G, by averaging a retraction: r̄=|G|^{-1}Σg r g^{-1}. Over a field k: every representation, of any dimension, is semisimple. Conversely k[G] semisimple implies G finite and |G|∈k^×.
as-functor: relative projectivity: the counit R[G]⊗V→V has a natural G-section iff |G|∈R^×.
why: G finite: ℤ acting on k² by a unipotent matrix; |G| invertible: 𝔽_p[ℤ/p]; R-split needed over rings: ℤ[1/2], 0→3ℤ[1/2]→ℤ[1/2]→ℤ/3→0
origin: native
compute: average over the group, or over a chain of transversals
engines: none
formal: mathlib MonoidAlgebra.exists_leftInverse_of_injective, LinearMap.equivariantProjection
needs: 084.irreducible-and-semisimple 076.integrals
test: over ℚ every finite group representation is semisimple ; not: over 𝔽_p for p∣|G|
from: api:084-A04 leaf:084-r04; Mathlib/RepresentationTheory/Maschke.lean

### 084.averaging
kind: method
statement: For G finite, |G|∈R^×: e=|G|^{-1}Σg is a central idempotent, π=ρ(e):V→V^G a natural projection, V=V^G⊕I_GV, V^G≅V_G. For infinite G this needs an invariant mean or reductive group (Reynolds operator), given as data.
as-functor: natural idempotent of id_{Rep}; (−)^G exact.
why: |G| invertible: N:V_G→V^G otherwise not bijective
origin: derived 084.group-algebra-modules 076.integrals
compute: sum over G, or product of averages over a chain of subgroups
engines: Oscar: reynolds_operator (https://github.com/oscar-system/Oscar.jl/blob/master/src/InvariantTheory/invariant_rings.jl)
formal: mathlib Representation.averageMap, Representation.isProj_averageMap
needs: 084.invariants 084.coinvariants 076.integrals 084.group-algebra-modules
test: rank V^G=|G|^{-1}Σtr(g) in characteristic 0 ; not: Σg itself is idempotent
from: api:084-A04; Mathlib/RepresentationTheory/Invariants.lean

### 084.isotypic-decomposition
kind: theorem
statement: For any V and simple S: V_S=sum of all submodules isomorphic to S. The sum Σ_SV_S is direct and equals soc(V). V=⊕_SV_S iff V is semisimple. For every V, Hom_G(S,V)⊗_DS≅V_S by f⊗s↦f(s), D=End_G(S) acting on S on the left and on Hom_G(S,V) by precomposition. No finiteness of V or G is used.
as-functor: V↦V_S subfunctor of the identity on Rep_R(G); every equivariant map preserves V_S.
why: semisimple V for V=⊕V_S: 𝔽_p[ℤ/p] has socle of dimension 1
origin: native
compute: with |G|∈k^×: V_S=e_SV with central idempotents e_S; else Hom_G(S,V) by linear algebra
engines: Hecke: central_primitive_idempotents (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; Hecke: composition_factors (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl)
formal: mathlib isotypicComponent, sSupIndep_isotypicComponents, sSup_isotypicComponents (semisimple M), LinearMap.le_comap_isotypicComponent ; new for Hom_G(S,V)⊗_D S≅V_S
needs: 084.irreducible-and-semisimple 084.schur-lemma semisimple-algebras.central-idempotents
test: k[G]=⊕V_S over ℂ with V_S≅S^{dim S} ; not: V_S=⊕S^{m} has canonical summands S
from: op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ParentMethods.twisted_invariant_module m:based:FiniteDimensionalTwistedInvariantModule m:based:project m:based:project_ambient m:based:projection_matrix m:based:twisted_invariant_module api:084-A04 leaf:084-r04; Mathlib/RingTheory/SimpleModule/Isotypic.lean

### 084.central-idempotents
kind: method
statement: k a field, G finite, |G|∈k^×, χ an absolutely irreducible character over k: e_χ=(χ(1)/|G|)Σχ(g^{-1})g. For a simple S over k with character χ_S and D=End(S), Z=Z(D), sum of e_χ over the Galois orbit with its values. They are the primitive central idempotents of k[G].
as-functor: bijection simple classes ↔ primitive idempotents of Z(k[G]).
why: |G| invertible as in the formula; absolutely irreducible: over ℝ, G=ℤ/3 has e of 2-dimensional S equal to e_ω+e_{ω²}
origin: derived 084.group-algebra-modules semisimple-algebras.central-idempotents
compute: from the character table and Galois orbits
engines: Sage: central_orthogonal_idempotents (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_semisimple_algebras_with_basis.py) ; GAP: CentralIdempotentsOfAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Hecke: central_primitive_idempotents (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: new from Representation.character
needs: 084.character 084.group-algebra-modules semisimple-algebras.central-idempotents
test: trivial character: e=|G|^{-1}Σg ; not: e_χ∈ℤ[G]
from: api:084-A04

### 084.character
kind: functor
statement: For V with underlying module finitely generated projective: χ_V(g)=tr(ρ(g))∈R, a class function; χ_{V⊕W}=χ_V+χ_W, χ_{V⊗W}=χ_Vχ_W, χ_{V^∨}(g)=χ_V(g^{-1}), additive on exact sequences of such V. χ_V(1)=rank·1_R.
as-functor: ring homomorphism K_0(finite projective Rep_R(G))→Cl(G,R), natural in G and R.
why: finitely generated projective: trace
origin: native
compute: one trace per conjugacy class
engines: Sage: character, brauer_character (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py) ; Oscar: character, natural_character (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GModule.jl)
formal: mathlib Representation.character, Representation.char_tensor, Representation.char_dual
needs: 084.object 084.tensor matrices-r.trace
test: permutation representation: fixed points of g ; not: χ_V determines V (unipotent and trivial representation of ℤ; over 𝔽_p, V^p has χ=0)
from: m:based:character m:groups:character m:groups:class_function m:groups:irreducible_characters api:084-A04; Mathlib/RepresentationTheory/Character.lean

### 084.character-orthogonality
kind: theorem
statement: k a field, G finite, |G|∈k^×: |G|^{-1}Σχ_V(g^{-1})χ_W(g)=dim_kHom_G(V,W)·1_k. For k algebraically closed the irreducible characters form a basis of Cl(G,k). In characteristic 0 χ_V determines V (dim V<∞).
as-functor: ⟨χ_V,χ_W⟩; isomorphism k⊗K_0(Rep)→Cl(G,k) for a splitting field k.
why: |G|∈k^×: the formula divides; algebraically closed (or splitting): over ℚ, G=ℤ/3 has 2 irreducibles and 3 classes; characteristic 0 for determination: χ_{V^p}=0
origin: native
compute: class sums with class sizes
engines: GAP: ScalarProduct, Irr (https://github.com/gap-system/gap/blob/master/lib/ctbl.gi) ; Oscar: scalar_product, character_table (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/group_characters.jl)
formal: mathlib FDRep.scalar_product_char_eq_finrank_equivariant, Representation.char_orthonormal (algebraically closed) ; new for the basis of class functions and for χ_V determining V
needs: 084.character 084.averaging 084.maschke
test: ⟨χ_{reg},χ_V⟩=dim V ; not: ⟨χ_V,χ_V⟩=1 characterizes simple V over non-splitting fields
from: api:084-A04

### 084.character-table
kind: constructor
statement: G finite: the square matrix χ_i(g_j) over a cyclotomic field ℚ(ζ_e), e=exp(G), rows irreducible complex characters, columns classes. Degrees divide |G|, Σχ_i(1)²=|G|. The table with power maps does not determine G.
as-functor: invariant under Aut(G) and Gal(ℚ(ζ_e)/ℚ) acting on rows and columns.
why: finite G: finitely many irreducible complex characters
origin: native
compute: Dixon–Schneider; Conlon for supersolvable groups
engines: GAP: CharacterTable, Irr, CharacterDegrees (https://github.com/gap-system/gap/blob/master/lib/ctbl.gd) ; GAP: PowerMap, PossibleClassFusions (https://github.com/gap-system/gap/blob/master/lib/ctblmaps.gd) ; GAP: ConstituentsOfCharacter (https://github.com/gap-system/gap/blob/master/lib/ctblfuns.gd) ; GAP: DecompositionMatrix (https://github.com/gap-system/gap/blob/master/lib/ctbl.gd) ; Oscar: character_table (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/group_characters.jl) ; Sage: character_table (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py)
formal: lean-categories LeanCategories/Algebra/ClassFunctionData.lean:69 (irreducibleCharacterTableData, the table over ℂ as a function) ; new for the cyclotomic entries, the degrees and squareness
needs: 084.character-orthogonality
test: S₃: degrees 1,1,2 ; not: D₄ and Q₈ have different tables
from: m:groups:character_table survey

### 084.operations-on-characters
kind: method
statement: Class functions: restriction, induction ind χ(g)=|H|^{-1}Σ_{x}χ°(x^{-1}gx), products, conjugate, Galois conjugate, Adams operations ψ^nχ(g)=χ(g^n), exterior and symmetric powers by Newton identities, determinant, kernel {g:χ(g)=χ(1)}, center {g:|χ(g)|=χ(1)} (complex).
as-functor: each is the shadow of the functor on Rep under 084.character.
why: |H| in the induction formula cancels when written over a transversal; Newton identities need n! invertible
origin: native
compute: class arithmetic
engines: GAP: InducedClassFunction, RestrictedClassFunction, SymmetricParts, AntiSymmetricParts, Symmetrizations, DeterminantOfCharacter, KernelOfCharacter, CentreOfCharacter, PermutationCharacter (https://github.com/gap-system/gap/blob/master/lib/ctblfuns.gd) ; Oscar: induce, restrict (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/group_characters.jl)
formal: mathlib Representation.char_tensor, Representation.char_dual, Representation.char_linHom ; lean-categories LeanCategories/Algebra/ClassFunctionData.lean:102 (inducedGeneralizedCharacterData, the formula over ℂ) ; new for Adams operations, powers, kernel and center
needs: 084.character 084.induction 084.restriction 084.schur-functors
test: ψ²χ=χ_{Sym²}−χ_{Λ²} ; not: ψ^nχ is always a character of a representation
from: survey

### 084.frobenius-schur
kind: method
statement: G finite, χ irreducible complex: ν(χ)=|G|^{-1}Σχ(g²)∈{1,0,−1}: real, non-real character, quaternionic. Invariant bilinear forms on V: (V^∨⊗V^∨)^G. Schur index m_k(χ) and rationality field k(χ).
as-functor: invariants of χ.
why: finite, complex: averaging and Schur's lemma over ℂ
origin: native
compute: class sum with the second power map
engines: GAP: Indicator (https://github.com/gap-system/gap/blob/master/lib/ctbl.gd) ; Oscar: indicator (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/group_characters.jl) ; Oscar: invariant_bilinear_forms (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/matrices/form_group.jl) ; Hecke: schur_index (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Ramification.jl)
formal: new from Representation.character
needs: 084.character-orthogonality 084.hom-and-dual
test: Q₈ degree 2: −1 ; not: real valued implies realizable over ℝ
from: survey

### 084.scalar-change
kind: functor
statement: R→S: S⊗_R−:Rep_R(G)→Rep_S(G), left adjoint to restriction of scalars, symmetric monoidal, commutes with res, ind. S⊗V^G→(S⊗V)^G is an isomorphism if S is flat over R and G finitely generated. Decomposition: reduction of a lattice mod p.
as-functor: natural in R.
why: flat: V=ℤ sign representation of ℤ/2, S=𝔽₂; finitely generated: R=ℤ, S=ℚ, G=⊕_{n≥2}ℤ/n on V=ℤ⊕⊕_nℤ/n by g·(m,t)=(m,t+mg), where ℚ⊗V^G=0 and (ℚ⊗V)^G=ℚ
origin: native
compute: matrices entrywise
engines: Oscar: extension_of_scalars, restriction_of_scalars (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GModule.jl) ; GAP: DecompositionMatrix (https://github.com/gap-system/gap/blob/master/lib/ctbl.gd)
formal: mathlib ModuleCat.extendScalars, CategoryTheory.Functor.mapAction (the notions) ; new for the functor on Rep, its adjunction and the comparison of invariants
needs: 084.object 084.invariants 025.extension-of-scalars
test: ℂ⊗_ℝ(ℝ² of ℤ/3)=ω⊕ω² ; not: simple stays simple
from: api:084-A01

### 084.brauer-characters
kind: method
statement: k of characteristic p, G finite, V finite dimensional: φ_V(g)=Σ of lifts to characteristic 0 roots of unity of eigenvalues of ρ(g), g p-regular; depends on a chosen lift of roots of unity. Determines the composition factors of V. Decomposition matrix D, Cartan matrix C=D^TD (for a splitting p-modular system), blocks.
as-functor: K_0(Rep_k(G))→class functions on p-regular elements, injective.
why: p-regular: eigenvalues of order prime to p lift uniquely
origin: native
compute: factor characteristic polynomials, lift by a Conway convention
engines: GAP: BrauerTable, DecompositionMatrix, PrimeBlocks (https://github.com/gap-system/gap/blob/master/lib/ctbl.gd) ; Sage: brauer_character (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/representation.py)
formal: new from WittVector.teichmuller and Matrix.charpoly
needs: 084.character 084.scalar-change finite-dimensional-algebras.cartan-matrix
test: S₃ at p=3: two irreducible Brauer characters ; not: φ_V determines V up to isomorphism
from: m:based:brauer_character survey; Serre part III

### 084.group-cohomology
kind: functor
statement: H^i(G,V)=Ext^i_{R[G]}(R,V), H_i(G,V)=Tor_i^{R[G]}(R,V): derived functors of invariants and coinvariants, for any G; bar complex Map(G^n,V). H^1=crossed homomorphisms/principal, H^2=extensions of G by V (V abelian). Shapiro: H^i(H,V)=H^i(G,coind V). Restriction, corestriction (finite index), inflation, cup product; |G|H^i=0 for G finite, i>0.
as-functor: δ-functors in V, contravariant pairs in (G,V).
why: finite index for corestriction: sum over cosets
origin: native
compute: resolutions for finite, polycyclic, or word-hyperbolic groups with given finite type resolution
engines: Oscar: cohomology_group, all_extensions (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/Cohomology.jl) ; GAP: TwoCohomology, TwoCocycles (https://github.com/gap-system/gap/blob/master/lib/twocohom.gd)
formal: mathlib groupCohomology, groupCohomologyIsoExt, groupHomology, groupHomologyIsoTor, groupCohomology.map (restriction, inflation), groupCohomology.coindIso ; lean-categories LeanCategories/Homological/GroupCohomologyCupProduct.lean:56 (groupCohomologyCupCochain, trivial coefficients ℤ) ; new for corestriction, general cup products and |G|H^i=0
needs: 084.group-algebra-modules 084.invariants 084.coinduction 081.ext-tor
test: H^i(ℤ/n,ℤ)=ℤ/n for i>0 even ; not: H^i(G,V)=0 for i>0 for G finite
from: api:084-A02

### 084.invariant-rings
kind: functor
statement: For V finite free, R[V]=Sym(V^∨), R[V]^G graded subalgebra; finitely generated for G finite and R Noetherian; Molien: H(t)=|G|^{-1}Σ1/det(1−tg) in characteristic 0. Primary and secondary invariants for a field. Reynolds operator from 084.averaging.
as-functor: V↦R[V]^G, (Rep_R(G) finite free)^op→GrAlg_R, for all equivariant maps.
why: finite G, Noetherian R: Noether; characteristic 0 for the numerical series, char∤|G| after lifting
origin: derived 084.hom-and-dual 084.invariants
compute: primary/secondary invariants by Gröbner bases
engines: Oscar: invariant_ring, primary_invariants, secondary_invariants, fundamental_invariants, molien_series (https://github.com/oscar-system/Oscar.jl/blob/master/src/InvariantTheory/invariant_rings.jl) ; GAP: MolienSeries (https://github.com/gap-system/gap/blob/master/lib/ctblmoli.gd) ; Singular: invariant_ring (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/finvar.lib)
formal: mathlib FixedPoints.subalgebra (the invariant subalgebra) ; new for finite generation, Molien's formula and the primary and secondary invariants
needs: 084.hom-and-dual 084.averaging graded-algebras.poincare-series
test: S_n on k^n: polynomial ring on elementary symmetric functions ; not: k[V]^G is Cohen–Macaulay for every field k and finite G (fails for ℤ/2 on V=𝔽₂[ℤ/2]³)
from: survey

### 084.projective-and-relative
kind: method
statement: P projective in Rep_R(G): summand of R[G]^{(I)}. For G finite: V⊗R[G] is free over R[G] on V if V is free over R; V projective iff V|_P projective for Sylow p-subgroups over a field of characteristic p. Vertex and source; Green correspondence. Stable module category.
as-functor: full subcategory closed under ⊗ with R-projective modules.
why: field of characteristic p: over ℤ all Sylow subgroups are needed
origin: native
compute: MeatAxe plus idempotents
engines: Oscar: indecomposition (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GModule.jl)
formal: mathlib Module.Projective, FDRep.instProjectiveOfNeZeroCastCard (|G| invertible in a field), Representation.leftRegularTensorTrivialIsoFree ; new for the Sylow criterion, vertices and the stable category
needs: 084.group-algebra-modules 084.tensor 084.restriction 025.is-projective
test: k[G/H] is projective iff p∤|H| ; not: every permutation module is projective
from: survey

### 084.grothendieck-tannaka
kind: theorem
statement: For a field k, G is recovered up to pro-algebraic completion as Aut^⊗ of the forgetful functor on finite dimensional representations; G finite: G=Aut^⊗. K_0 with ⊗: the representation ring R_k(G), a λ-ring.
as-functor: Rep:Grp^op→symmetric monoidal categories over k.
why: finite G for recovering G itself: ℤ is replaced by its algebraic hull
origin: native
compute: representation ring from the character table
engines: none
formal: mathlib TannakaDuality.FiniteGroup.equiv (finite groups) ; new for the pro-algebraic completion and the representation ring
needs: 084.tensor 084.forget-to-modules 076.affine-group-schemes
test: D₄ and Q₈ have equal fusion rules, distinct symmetric categories ; not: the ring R_ℂ(G) determines G
from: survey; Mathlib/RepresentationTheory/Tannaka.lean

### 084.invariants-saturated
kind: theorem
statement: Let R be commutative and V an R-module with a linear G-action in which regular elements of R act injectively. If r is regular and rv∈V^G, then v∈V^G. Hence V/V^G is torsion-free, and V^G=V∩(V⊗K)^G for the total fraction ring K of R.
as-functor: 084.invariants on torsion-free representations takes values in saturated submodules, 028.saturation(V^G)=V^G.
why: torsion-free: on V=ℤ/4 with the action of −1 one has V^G={0,2}, and V/V^G=ℤ/2 has torsion.
origin: native
compute: nothing to compute.
engines: none
formal: mathlib Representation.invariants (the notion) ; new for the saturation
needs: 084.invariants 028.saturation 025.torsion
test: for the exchange of coordinates on ℤ² the quotient by the diagonal is ℤ. not: the same quotient for the module 2ℤ²+ℤ(1,1) has torsion.
from: ; mathematics
