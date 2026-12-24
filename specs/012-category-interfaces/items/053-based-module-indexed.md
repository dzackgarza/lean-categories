# 053-based-module-indexed: Modules with a chosen basis, arbitrary index set, basis-preserving maps
objects: triples (I, M, b) with I a set, M a left R-module, b : R^(I) ≅ M a chosen isomorphism; equivalently a family (b_i)_{i∈I} in M such that every element is a unique finitely supported combination Σ c_i b_i. R is any ring; I may be infinite.
morphisms: (I,M,b) → (J,N,b') is a pair (σ : I → J, f : M → N linear) with f(b_i) = b'_{σ(i)}, so f = b'∘R^(σ)∘b⁻¹ is determined by σ. The fibre BasedModule(R,I) has σ = id_I; all linear maps between based modules belong to 055-coord-indexed.
kind: chosen
paired-with: 057-free-modules (existence of a basis); functor 053.to-free, choice in the other direction only into 055 by 057.choose-basis
equality: morphisms: σ = σ'. Elements of M: equality of the finitely supported coordinate families, decidable when equality in I and R is (053.zero-decision). Isomorphism over id_I: always exactly one.
forgets-to: 053.forget-to-modules 053.forget-to-index 053.to-free-cover 053.to-free 055.from-based
parallel-routes: to Mod_R by 053.to-free-cover then 051.forget-to-modules and by 053.to-free then 057.forget-to-modules: cell 053.forget-square. To Sets the index set and the underlying set are different: two functors 053.forget-to-index 053.forget-to-modules.

### 053.from-basis
kind: constructor
statement: A family (b_i)_{i∈I} in M is a basis iff its transpose R^(I) → M is bijective: it generates M and Σ c_i b_i = 0 with finite support forces all c_i = 0. The object (I,M,b) is that isomorphism together with its inverse. The standard object is (I, R^(I), id) with basis e_i.
as-functor: the object R^(I) is the value of the functor 053.standard; every object is isomorphic to one of these by b itself.
why: finite support: with infinite sums allowed no notion of basis survives (ℤ^ℕ is not free on the vectors e_i).
origin: native
compute: constructing the standard object is always possible; checking that a finite family in R^n is a basis is invertibility of its matrix (matrices-r.inverse).
engines: Sage: CombinatorialFreeModule (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/free_module.py#L37) ; Oscar: free_module (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeMod.jl#L56) ; Hecke: basis (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/Fields.jl#L128)
formal: mathlib Module.Basis.mk [Mathlib/LinearAlgebra/Basis/Basic.lean:114]
needs: 025.free 025.free-forgetful-adjunction
test: (1,0),(1,1) is a basis of ℤ². not: (2,0),(0,1) is a basis of ℤ².
from: api:053-A01 leaf:053-r01 m:based:CombinatorialFreeModule m:based:FreeModuleBasis m:based:Basis_abstract m:based:FreeModule m:based:FiniteRankFreeModule cat:modules_with_basis:ModulesWithBasis cat:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis cap:modules.with-basis ; Sage's category has all linear maps as morphisms, which is 055

### 053.standard
kind: functor
statement: The functor I ↦ (I, R^(I), id), σ ↦ (σ, R^(σ)) from Sets. It is an equivalence of categories with quasi-inverse 053.forget-to-index; over a fixed I the fibre BasedModule(R,I) is contractible: between any two objects there is exactly one map, and it is an isomorphism.
as-functor: equivalence Sets ≃ BasedModule(R); (I,M,b) ≅ (I,R^(I),id) by the component b.
why: none
origin: native
compute: identity on indices.
engines: none
formal: new: from Module.Basis.repr
needs: 053.from-basis 025.free
test: for bases v of ℤ² and w of another free rank 2 module there is one linear map with v_i ↦ w_i. not: Aut of an object in the fibre over I is GL(M) (it is trivial).
from: none ; api:053-A01 fixes I

### 053.forget-to-index
kind: functor
statement: (I,M,b) ↦ I, (σ,f) ↦ σ, inverse equivalence to 053.standard. An enumeration, a linear order or a finiteness property of I is structure on this value and is added by pullback along this functor.
as-functor: equivalence BasedModule(R) → Sets.
why: none
origin: native
compute: projection.
engines: none
formal: new: the index type of Module.Basis
needs: 053.standard
test: R[x] with the monomial basis has index set ℕ. not: the index set of a free module without chosen basis is a functor of the module under linear maps.
from: m:based:keys m:based:set_order m:based:get_order m:based:get_order_key ; Sage stores an ordering of the keys, which is a chosen order on this set

### 053.forget-to-modules
kind: functor
statement: (I,M,b) ↦ M, (σ,f) ↦ f to Mod_R. Faithful for R ≠ 0, not full.
as-functor: BasedModule(R) → Mod_R; its composite with 053.standard is 025.free.
why: R ≠ 0 for faithfulness: over the zero ring all σ give the same map.
origin: native
compute: projection.
engines: none
formal: lean-categories LeanCategories.Modules.BasedModule.forget (R commutative) ; new for a noncommutative ring
needs: 053.standard 025.free
test: the swap of the basis of ℤ² is sent to the linear map (x,y) ↦ (y,x). not: the shear (x,y) ↦ (x+y,y) is the image of a map of based modules ℤ² → ℤ² with standard bases.
from: api:053-A03 leaf:053-r03 m:based:module

### 053.to-free-cover
kind: functor
statement: A basis is a generating family with no relations: (I,M,b) ↦ (I,M,b) regarded as the surjection R^(I) ↠ M. This is fully faithful; the image consists of the covers with relation submodule 0.
as-functor: fully faithful functor BasedModule(R) → FreeCover(R) over Sets.
why: none
origin: native
compute: forget the inverse of b; no algorithm.
engines: none
formal: lean-categories LeanCategories.Modules.basedModuleToFreeCover (R commutative) ; new for a noncommutative ring
needs: 053.from-basis 051.from-generators 051.relations
test: the basis (1) of ℤ is a cover with relations 0. not: the cover (2,3) of ℤ is in the image.
from: api:053-A03 leaf:053-r03 api:051-A07 leaf:051-r07

### 053.to-free
kind: functor
statement: (I,M,b) ↦ M as an object of the full subcategory of free modules: the chosen basis is forgotten and only its existence is kept. Surjective on objects, not full, no section as functor into this category.
as-functor: BasedModule(R) → Free_R; forgets (σ,f) to f.
why: none
origin: native
compute: projection.
engines: none
formal: lean-categories LeanCategories.Modules.BasedModule.toFreeModuleCat (R commutative) ; new for a noncommutative ring
needs: 053.from-basis 057.free
test: both bases (1) and (−1) of ℤ map to ℤ. not: there is a functor Free_ℤ → BasedModule(ℤ) splitting it (−1 on ℤ would have to permute a one-element basis).
from: api:053-A03 leaf:053-r03

### 053.forget-square
kind: cell
statement: Both routes to modules, through covers and through free modules, give M and f.
as-functor: identity natural isomorphism 051.forget-to-modules ∘ 053.to-free-cover = 057.forget-to-modules ∘ 053.to-free = 053.forget-to-modules.
why: none
origin: native
compute: identities.
engines: none
formal: new: reflexivity
needs: 053.to-free-cover 053.to-free 051.forget-to-modules 057.forget-to-modules 053.forget-to-modules
test: R[x] with monomials goes to the module R[x] by both routes. not: the component is the coordinate isomorphism b.
from: none ; coherence of A053-3

### 053.coordinates
kind: method
statement: The inverse b⁻¹ : M → R^(I), x ↦ (x_i), the unique finitely supported family with x = Σ x_i b_i. It is linear, and for a map (σ,f) the coordinates of f(x) at j are Σ_{σ(i)=j} x_i.
as-functor: natural isomorphism from 053.forget-to-modules to 025.free ∘ 053.forget-to-index, with inverse b.
why: finite support: the element of ℤ[x] with all coordinates 1 does not exist.
origin: native
compute: stored coordinates: finite dictionaries keyed by I; for a basis given in an ambient R^n by solving a linear system.
engines: Sage: monomial_coefficients (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L968) ; Oscar: coordinates (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/Posur.jl#L455) ; Hecke: coordinates (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/FPModuleDedekind.jl#L145) ; GAP: Coefficients (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L490)
formal: mathlib Module.Basis (field repr) [Mathlib/LinearAlgebra/Basis/Defs.lean:87]
needs: 053.from-basis 053.standard
test: in ℤ² with basis (1,0),(1,1) the vector (5,3) has coordinates (2,3). not: its coordinates in that basis are (5,3).
from: m:based:monomial_coefficients m:based:dict m:based:coordinates m:based:coordinate_vector op:modules_with_basis:ModulesWithBasis.ElementMethods.monomial_coefficients op:modules_with_basis:ModulesWithBasis.ElementMethods.items op:modules_with_basis:ModulesWithBasis.ElementMethods.coefficients m:based:items m:based:IndexedFreeModuleElement

### 053.coordinate-functional
kind: method
statement: For i ∈ I the linear map b_i^* : M → R, x ↦ x_i, with b_i^*(b_j) = δ_ij. For infinite I the family (b_i^*) is independent but does not generate Hom_R(M,R) ≅ R^I.
as-functor: for fixed I: element (i ↦ b_i^*) of Hom(M,R)^I, natural for isomorphisms over id_I; for (σ,f): b'^*_j∘f = Σ_{σ(i)=j} b_i^* on each element.
why: none
origin: derived 053.coordinates 025.free 025.dual
compute: dictionary lookup.
engines: Sage: coefficient (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L1550)
formal: mathlib Module.Basis.coord [Mathlib/LinearAlgebra/Basis/Defs.lean:663]
needs: 053.coordinates
test: b_2^*(2b_1+3b_2) = 3. not: for I = ℕ the functional x ↦ Σ x_i is a finite combination of the b_i^*.
from: op:modules_with_basis:ModulesWithBasis.ElementMethods.coefficient m:based:element m:based:linear_form ; Sage FiniteRankFreeModule.linear_form builds elements of the dual

### 053.linear-combination
kind: method
statement: b : R^(I) → M, (c_i) ↦ Σ c_i b_i for finitely supported c. The values b_i, the terms c b_i and finite sums of terms are its values on e_i, c e_i and their sums.
as-functor: natural isomorphism 025.free ∘ 053.forget-to-index → 053.forget-to-modules, inverse to 053.coordinates.
why: none
origin: derived 053.coordinates
compute: finite sums; duplicates of an index are added.
engines: Sage: linear_combination (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/free_module.py#L1054) ; GAP: LinearCombination (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L520) ; Sage: sum_of_terms (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/free_module.py#L1155) ; Sage: from_vector (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/free_module.py#L1007)
formal: mathlib Finsupp.linearCombination [Mathlib/LinearAlgebra/Finsupp/LinearCombination.lean:55]
needs: 053.coordinates
test: in ℤ[x], the pairs (0,1),(2,3) give 1+3x². not: the pairs (2,1),(2,1) give x² (they give 2x²).
from: m:based:linear_combination m:based:sum_of_terms m:based:term m:based:monomial m:based:from_vector m:based:sum op:modules_with_basis:ModulesWithBasis.ParentMethods.term op:modules_with_basis:ModulesWithBasis.ParentMethods.monomial op:modules_with_basis:ModulesWithBasis.ParentMethods.sum_of_terms op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ParentMethods.from_vector op:modules_with_basis:ModulesWithBasis.ParentMethods.sum_of_monomials m:based:linear_combination_of_basis m:based:element op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ParentMethods.gens

### 053.support
kind: method
statement: supp(x) = {i ∈ I : x_i ≠ 0}, a finite subset of I. supp(x+y) ⊆ supp x ∪ supp y; supp x = ∅ iff x = 0. Its cardinality (number of nonzero coordinates), the terms x_i b_i and the basis elements b_i with i in the support are read from it.
as-functor: map of sets U(M) → finite subsets of I, natural for (σ,f) with σ injective; for general σ only supp f(x) ⊆ σ(supp x).
why: natural only for injective σ: σ : {1,2} → {1} sends b_1−b_2 to 0, whose support is empty while σ(supp) = {1}.
origin: derived 053.coordinates 001.finitely-supported-functions
compute: decidable equality x_i = 0 in R on the finitely many stored indices.
engines: Sage: support (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L3801) ; Sage: monomials (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L1743) ; Sage: terms (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L1767)
formal: mathlib Finsupp (field support) [Mathlib/Data/Finsupp/Defs.lean:87]
needs: 053.coordinates 001.finitely-supported-functions
test: supp(1+3x²) = {0,2} in ℤ[x]. not: supp(x+y) = supp x ∪ supp y (x = b_1, y = −b_1).
from: m:based:support op:modules_with_basis:ModulesWithBasis.ElementMethods.support op:modules_with_basis:ModulesWithBasis.ElementMethods.length op:modules_with_basis:ModulesWithBasis.ElementMethods.monomials op:modules_with_basis:ModulesWithBasis.ElementMethods.terms op:modules_with_basis:ModulesWithBasis.ElementMethods.support_of_term m:based:list m:based:nonzero_positions

### 053.zero-decision
kind: decision
statement: x = 0 iff all coordinates vanish; x = y iff x_i = y_i for all i in supp x ∪ supp y.
as-functor: characteristic map of the diagonal of U(M), natural for isomorphisms of based modules.
why: decidable equality in R and I is computability; the statement holds for every R.
origin: derived 053.support
compute: finite comparison when equality in R is decidable (ℤ, ℚ, number fields, 𝔽_q; not computable reals).
engines: Sage: is_zero (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L1630)
formal: mathlib Module.Basis (extensionality through repr) [Mathlib/LinearAlgebra/Basis/Defs.lean:87]
needs: 053.support
test: b_1+b_2−b_1−b_2 = 0. not: b_1 = b_2 for i = 1 ≠ 2 over ℤ.
from: op:modules_with_basis:ModulesWithBasis.ElementMethods.is_zero m:based:is_zero

### 053.leading-term
kind: method
statement: Let I carry a linear order and x ≠ 0. The leading index is max supp(x), the trailing index min supp(x); leading coefficient x_k, leading monomial b_k and leading term x_k b_k are read at k = max, and the trailing versions at k = min.
as-functor: map U(M)∖{0} → I × (U(R)∖{0}) on the category of based modules with linearly ordered index set, natural for strictly monotone σ.
why: linear order: with a partial order max supp need not exist ({(1,0),(0,1)} in ℕ²). Finite support gives the maximum. Strict monotonicity: a non-monotone σ changes which index is largest.
origin: derived 053.support 009.linear-order
compute: one scan of the support with a decidable order on I.
engines: Sage: leading_item (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L1884) ; Sage: leading_term (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L2014) ; Sage: trailing_term (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L2207) ; Oscar: leading_term (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/FreeModElem-orderings.jl#L257) ; Macaulay2: leadTerm (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc7.m2#L6) ; Singular 4.3.2: lead, leadcoef, leadmonom (kernel commands)
formal: mathlib Finsupp (field support) [Mathlib/Data/Finsupp/Defs.lean:87], Finset.max' ; new for the leading and trailing terms of a based module
needs: 053.support 009.linear-order
test: for 5x+3x² in ℤ[x] with the usual order on ℕ the leading term is 3x² and the trailing term 5x. not: the leading index of x+y is the maximum of the leading indices of x and y (x²+x, −x²).
from: op:modules_with_basis:ModulesWithBasis.ElementMethods.leading_coefficient op:modules_with_basis:ModulesWithBasis.ElementMethods.leading_item op:modules_with_basis:ModulesWithBasis.ElementMethods.leading_monomial op:modules_with_basis:ModulesWithBasis.ElementMethods.leading_support op:modules_with_basis:ModulesWithBasis.ElementMethods.leading_term op:modules_with_basis:ModulesWithBasis.ElementMethods.trailing_coefficient op:modules_with_basis:ModulesWithBasis.ElementMethods.trailing_item op:modules_with_basis:ModulesWithBasis.ElementMethods.trailing_monomial op:modules_with_basis:ModulesWithBasis.ElementMethods.trailing_support op:modules_with_basis:ModulesWithBasis.ElementMethods.trailing_term m:based:monic ; Sage's cmp or key argument is the chosen order

### 053.monic
kind: decision
statement: For an ordered index set, x is monic if its leading coefficient is 1; when the leading coefficient u is a unit, u⁻¹x is monic.
as-functor: subset of U(M)∖{0}, stable under maps with strictly monotone σ.
why: scaling needs a unit leading coefficient: 2x+1 ∈ ℤ[x] is not a scalar multiple of a monic element of ℤ[x].
origin: derived 053.leading-term
compute: decidable equality with 1; inverse of a unit.
engines: Sage: monic (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L3169)
formal: mathlib Polynomial.Monic: only for the monomial basis of R[x] [Mathlib/Algebra/Polynomial/Degree/Defs.lean:62]
needs: 053.leading-term
test: 2x+4 over ℚ scales to x+2. not: 2x+4 is monic over ℚ.
from: m:based:monic

### 053.map-support
kind: functor
statement: For a map of sets σ : I → J the linear map R^(σ) : Σ x_i b_i ↦ Σ x_i b'_{σ(i)}, coefficients of indices with the same image being added. For a partial map σ : I ⇀ J the terms outside its domain are sent to 0; this is 053.standard on pointed sets with the base point killed.
as-functor: image of σ under 053.standard, transported along b and b'; for partial maps the functor Sets_* → Mod_R, (I,∗) ↦ R^(I)/R·e_∗.
why: none
origin: derived 053.standard 053.coordinates
compute: relabel keys and add collisions.
engines: Sage: map_support (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L2327) ; Sage: map_support_skip_none (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L2369) ; Sage: map_item (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L2405)
formal: mathlib Finsupp.lmapDomain [Mathlib/LinearAlgebra/Finsupp/Defs.lean:168]
needs: 053.standard 053.linear-combination
test: with σ(1)=σ(2)=1, 2b_1+3b_2 ↦ 5b_1. not: supp of the image is σ(supp x) for all x.
from: op:modules_with_basis:ModulesWithBasis.ElementMethods.map_support op:modules_with_basis:ModulesWithBasis.ElementMethods.map_support_skip_none op:modules_with_basis:ModulesWithBasis.ElementMethods.map_item op:modules_with_basis:ModulesWithBasis.ParentMethods.monomial_or_zero_if_none

### 053.map-coefficients
kind: functor
statement: For an additive map φ : R → R' with φ(0) = 0 the map Σ x_i b_i ↦ Σ φ(x_i) b'_i is additive; when φ is a ring map it is the unit M → R'⊗_R M of extension of scalars in coordinates and is φ-semilinear, rx ↦ φ(r)·(image of x). For arbitrary φ with φ(0)=0 it is only a map of sets.
as-functor: for ring maps: natural transformation M → φ^*(R'⊗_R M) on based modules; functorial in φ.
why: φ(0) = 0 so that the image has finite support; φ(r) = r+1 on I = ℕ would give infinite support.
origin: derived 025.extension-of-scalars 053.coordinates
compute: apply φ to the finitely many stored coefficients.
engines: Sage: map_coefficients (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L2248) ; AbstractAlgebra: map_entries (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7866) ; Macaulay2: promote (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/promote-doc.m2#L113)
formal: mathlib Finsupp.mapRange.linearMap [Mathlib/LinearAlgebra/Finsupp/Defs.lean:234]
needs: 053.coordinates 053.base-change
test: reduction ℤ → ℤ/2 sends 2b_1+3b_2 to b_2. not: squaring coefficients is an additive map ℤ² → ℤ².
from: op:modules_with_basis:ModulesWithBasis.ElementMethods.map_coefficients op:modules_with_basis:ModulesWithBasis.ElementMethods.change_ring m:based:change_ring m:based:base_extend m:based:apply_map

### 053.base-change
kind: functor
statement: For φ : R → R' and (I,M,b) the module R'⊗_R M has basis 1⊗b_i with the same index set.
as-functor: BasedModule(R) → BasedModule(R'), identity on Sets under 053.standard; lies over 025.extension-of-scalars.
why: none
origin: derived 025.extension-of-scalars 053.standard
compute: relabel the coefficient ring.
engines: Sage: base_extend (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L1183) ; Oscar: base_change (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/Schemes/AffineSchemeOpenSubscheme/Objects/Methods.jl#L212)
formal: mathlib Module.Basis.baseChange (commutative rings) [Mathlib/LinearAlgebra/TensorProduct/Basis.lean:65] ; new for noncommutative rings
needs: 053.standard 025.extension-of-scalars
test: ℤ/2⊗ℤ² has basis 1⊗e_1, 1⊗e_2. not: every basis of ℤ/5⊗ℤ is the reduction of a basis of ℤ (2̄ is not the class of 1 or −1).
from: m:based:base_extend m:based:change_ring

### 053.restriction-tower
kind: constructor
statement: If R → R' is a ring map, (a_j)_{j∈J} is a basis of R' as left R-module and (b_i)_{i∈I} is a basis of the R'-module M, then (a_j b_i)_{(j,i)∈J×I} is a basis of M as R-module.
as-functor: functor BasedModule(R') × {based left R-module structure on R'} → BasedModule(R), over 025.restriction-of-scalars and 001.product on index sets.
why: none
origin: derived 025.restriction-of-scalars 001.product
compute: coordinates: expand each R'-coordinate in the basis (a_j).
engines: GAP: BlownUpMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1517) ; Sage: vector_space (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L5090)
formal: mathlib Module.Basis.smulTower [Mathlib/RingTheory/AlgebraTower.lean:124]
needs: 053.from-basis 025.restriction-of-scalars 001.product
test: ℂ² over ℝ has basis (1,0),(i,0),(0,1),(0,i). not: a basis of M over R is always a basis over R'.
from: m:based:nonembedded_free_module ; matrix version matrices-r.blown-up

### 053.reindex
kind: functor
statement: A bijection σ : I → J turns (I,M,b) into (J,M,b∘R^(σ⁻¹)), the same module with basis b'_{σ(i)} = b_i; transport along σ and σ⁻¹ are inverse.
as-functor: transport along isomorphisms for 053.forget-to-index; functor from the groupoid of bijections.
why: none
origin: derived 053.standard
compute: relabelling of keys.
engines: none
formal: mathlib Module.Basis.reindex [Mathlib/LinearAlgebra/Basis/Defs.lean:183]
needs: 053.standard 053.forget-to-index
test: the swap turns (b_1,b_2) into (b_2,b_1). not: reindexing changes the underlying module.
from: m:based:permute_rows api:053-A02 leaf:053-r02

### 053.change-of-frame
kind: method
statement: Two bases b : R^(I) ≅ M, b' : R^(J) ≅ M of one module give the isomorphism b'⁻¹∘b : R^(I) → R^(J), sending b-coordinates of x to b'-coordinates of x. Then b''⁻¹b = (b''⁻¹b')(b'⁻¹b) and b⁻¹b = id.
as-functor: the simplicial kernel of 053.to-free over M: a functor from the contractible groupoid on the set of bases of M to the groupoid of free modules R^(I).
why: none
origin: derived 053.coordinates 053.linear-combination
compute: coordinates of the b_i in the basis b': a column-finite matrix; for finite I, J one linear solve or inversion.
engines: Oscar: coordinates (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/Posur.jl#L455)
formal: mathlib Module.Basis.toMatrix: matrix of b'-coordinates of a family (commutative R) [Mathlib/LinearAlgebra/Matrix/Basis.lean:54] ; new for a noncommutative ring
needs: 053.coordinates 053.linear-combination
test: from the basis (1,0),(1,1) of ℤ² to the standard basis it is the matrix with columns (1,0),(1,1). not: the coordinate change from b to b' and from b' to b are equal in general.
from: api:053-A02 leaf:053-r02 m:based:change_of_basis m:based:user_to_echelon_matrix m:based:echelon_to_user_matrix m:based:set_change_of_basis m:based:has_user_basis

### 053.direct-sum
kind: functor
statement: For based modules (I_k,M_k,b_k), k ∈ K any set, ⊕M_k has the basis indexed by ⊔I_k. It is the coproduct of BasedModule(R); the injections are the inclusions of index sets. The projections ⊕M_k → M_k are linear for every K but do not send basis vectors to basis vectors; ⊕M_k is the product of the M_k in Mod_R only if almost all M_k are 0.
as-functor: coproduct, transported from 001.coproduct by 053.standard, over 025.direct-sum.
why: none
origin: derived 001.coproduct 025.direct-sum 053.standard
compute: tag the indices.
engines: Oscar: direct_sum (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/DirectSum.jl#L153) ; Sage: CombinatorialFreeModule_CartesianProduct (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/free_module.py#L1738)
formal: mathlib Module.Basis.prod (two summands) [Mathlib/LinearAlgebra/Basis/Prod.lean:43] ; new for any family and the coproduct property
needs: 053.standard 001.coproduct 025.direct-sum
test: R[x]⊕R has basis {(1,n)} ∪ {(2,∗)}. not: for infinitely many M_k ≠ 0 over ℤ the product ∏M_k has the disjoint union as basis.
from: m:based:CombinatorialFreeModule_CartesianProduct m:based:cartesian_embedding m:based:cartesian_projection m:based:cartesian_factors cat:modules_with_basis:ModulesWithBasis.CartesianProducts m:based:CartesianProductWithFlattening

### 053.tensor
kind: functor
statement: R commutative. M⊗_R N of based modules has the basis b_i⊗c_j indexed by I×J; coordinates of x⊗y are x_i y_j. With the unit R with basis 1 this is a symmetric monoidal structure on BasedModule(R), corresponding to × on Sets.
as-functor: symmetric monoidal structure; 053.standard is strong monoidal (Sets,×) → (BasedModule(R),⊗).
why: R commutative: for the module structure on M⊗N and for b_i⊗c_j to be linear in both factors.
origin: derived 025.tensor 001.product 053.standard
compute: products of finitely many coefficients.
engines: Sage: tensor (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L974) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2378) ; Sage: tensor_constructor (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/free_module.py#L1552)
formal: mathlib Module.Basis.tensorProduct [Mathlib/LinearAlgebra/TensorProduct/Basis.lean:39]
needs: 053.standard 025.tensor 001.product
test: (b_1+2b_2)⊗c_1 has coordinates 1 at (1,1) and 2 at (2,1). not: every element of M⊗N is a pure tensor x⊗y (b_1⊗c_1+b_2⊗c_2).
from: m:based:CombinatorialFreeModule_Tensor m:based:tensor_constructor m:based:tensor_factors op:modules_with_basis:ModulesWithBasis.ElementMethods.tensor op:modules_with_basis:ModulesWithBasis.ParentMethods.tensor cat:modules_with_basis:ModulesWithBasis.TensorProducts cat:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.TensorProducts op:modules_with_basis:ModulesWithBasis.TensorProducts.ElementMethods.apply_multilinear_morphism

### 053.extend-to-basis
kind: constructor
statement: Let R be a division ring, L ⊆ M independent and L ⊆ G ⊆ M with G generating. There is B with L ⊆ B ⊆ G a basis. In particular every generating family contains a basis and every independent family extends to one.
as-functor: object-level choice; not functorial.
why: division ring: over ℤ the independent set {2} does not extend to a basis of ℤ and {2,3} contains none. For infinite G Zorn's lemma is used (truth).
origin: native
compute: finite families in R^n over a computable division ring: one row reduction, choosing pivot columns; the leftmost choice is the greedy one.
engines: GAP: BaseSteinitzVectors (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1484) ; Sage: complement (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L5021)
formal: mathlib Module.Basis.extendLe, Module.Basis.extend [Mathlib/LinearAlgebra/Basis/VectorSpace.lean:55]
needs: 053.from-basis
test: over ℚ, (2,0) extends to a basis with a standard vector. not: over ℤ, (2,0) extends to a basis of ℤ².
from: m:based:complement m:based:augment api:057-A01

### 053.span-basis
kind: constructor
statement: If (v_j)_{j∈J} is an independent family in M, it is a basis of its span: (J, ⟨v⟩, v) is a based module and the inclusion ⟨v⟩ ↪ M is a linear map.
as-functor: functor from independent families with maps of index sets and compatible linear maps to BasedModule(R).
why: none
origin: derived 051.span-cover 053.to-free-cover
compute: independence test is 053.independence-decision; coordinates in the span by linear solving.
engines: Sage: span_of_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L4284) ; Sage: submodule_with_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L4355) ; GAP: SubmoduleNC (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/module.gd#L647)
formal: mathlib Module.Basis.span [Mathlib/LinearAlgebra/Basis/Basic.lean:173]
needs: 051.span-cover 053.to-free-cover 053.independence-decision
test: (2,0),(0,3) is a basis of its span 2ℤ⊕3ℤ in ℤ². not: every submodule of a module with basis is the span of an independent family (the ideal (2,x) of ℤ[x]).
from: m:based:span_of_basis m:based:submodule_with_basis m:based:subspace_with_basis m:based:SubmoduleWithBasis

### 053.independence-decision
kind: decision
statement: A family (v_j)_{j∈J} in M is linearly independent iff ker(R^(J) → M) = 0; iff every finite subfamily is. A nonzero element of this kernel is a linear dependence relation.
as-functor: subset of families: every linear map f reflects independence ((f v_j) independent ⟹ (v_j) independent), injective f preserve it.
why: none
origin: derived 051.relations
compute: finite J in R^n: kernel of a matrix; over a commutative ring, McCoy: columns of an n×k matrix are independent iff its k×k minors have zero annihilator in R.
engines: Sage: are_linearly_dependent (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L3564) ; Sage: linear_dependence (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L5137) ; PARI/GP 2.15.4: matker (built-in help ?matker) ; AbstractAlgebra: rank (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L3359)
formal: mathlib LinearIndependent [Mathlib/LinearAlgebra/LinearIndependent/Defs.lean:97]
needs: 051.relations
test: (2,0),(0,3) are independent over ℤ. not: (2),(3) are independent in ℤ (3·2−2·3 = 0).
from: m:based:are_linearly_dependent m:based:linear_dependence

### 053.projection-section
kind: method
statement: For a subset J ⊆ I of the index set: the inclusion R^(J)·b ↪ M and the linear projection M → span(b_j)_{j∈J}, x ↦ Σ_{j∈J} x_j b_j, whose composite on the span is the identity; the kernel is span(b_i)_{i∉J}. So a sub-index-set gives a direct sum decomposition of M.
as-functor: functor from subsets of I to idempotents of End_R(M), J ↦ p_J with p_J p_{J'} = p_{J∩J'}.
why: none
origin: derived 053.direct-sum
compute: filter the dictionary of coordinates.
engines: Sage: retract (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L7180) ; Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L793)
formal: mathlib Finsupp.filter [Mathlib/Data/Finsupp/Basic.lean:658]
needs: 053.direct-sum 053.coordinates
test: in ℤ³ with J = {1,3}, (4,5,6) projects to (4,0,6). not: the projection depends only on the submodule spanned by b_j, j ∈ J (in ℤ² with bases e_1,e_2 and e_1,e_1+e_2 the projections onto ℤe_1 differ).
from: m:based:retract

### 053.cardinality
kind: method
statement: |U(M)| = |U(R)|^|I| for I finite, and max(|R|,|I|) for I infinite and |R| > 1; it is 1 for R = 0. U(M) is finite iff I is empty, or R = 0, or both I and R are finite. The rank of (I,M,b) is |I|, read from the index set.
as-functor: functor Core(BasedModule(R)) → cardinals, 005.cardinality ∘ 025.forget-to-sets ∘ 053.forget-to-modules.
why: the two cases are different numbers: for I infinite the finitely supported functions are fewer than all functions (ℤ/2 and I = ℕ give ℵ_0, not 2^ℵ_0).
origin: derived 005.cardinality 001.finitely-supported-functions 053.coordinates
compute: when |R| and |I| are known.
engines: Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L914) ; GAP: Size (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd#L1535)
formal: mathlib Module.card_eq_pow_finrank (finite free case) ; Cardinal arithmetic Cardinal.mk_finsupp_lift_of_infinite for I infinite [Mathlib/FieldTheory/Finiteness.lean:92]
needs: 053.coordinates 005.cardinality 001.finitely-supported-functions
test: (ℤ/3)² has 9 elements. not: (ℤ/2)[x] is uncountable.
from: op:modules_with_basis:ModulesWithBasis.ParentMethods.cardinality op:modules_with_basis:ModulesWithBasis.ParentMethods.is_finite m:based:cardinality m:based:is_finite op:modules_with_basis:ModulesWithBasis.ParentMethods.dimension op:modules_with_basis:ModulesWithBasis.ParentMethods.rank

### 053.enumeration
kind: method
statement: From an enumeration of U(R) starting with 0 and one of I, the enumeration of U(M) is the one of finitely supported functions I → R transported along b. No algorithm belongs to the module: the output changes with the basis and the two enumerations.
as-functor: transport of enumerations along the isomorphism U(b) : U(R^(I)) ≅ U(M).
why: R and I countable: ℝ as ℝ-module has no enumeration. The 0 of R must be recognised to keep supports finite (computability).
origin: derived 046.finite-support-traversal 053.coordinates 025.forget-to-sets
compute: every enumerated R and I with decidable x = 0 in R.
engines: GAP: EnumeratorByBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L366)
formal: new: Countable instance for Finsupp (existence); Encodable from it with chosen enumerations
needs: 053.coordinates 046.enumeration 046.finite-support-traversal
test: for ℤ[x] with the monomial basis the set of polynomials is listed without repetition. not: the listing is invariant under linear automorphisms.
from: none ; leaf:054-r03 is the finite case, survey 5.7

