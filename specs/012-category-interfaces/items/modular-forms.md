# modular-forms: Classical modular forms
objects: Triples (Γ,k,ρ) with Γ an arithmetic subgroup, k an integer (or half-integer with multiplier) weight and a character; the object is the space M_k(Γ,χ;R) of holomorphic forms, and forms over a base ring R by q-expansion or geometrically.
morphisms: Inclusions of groups, slash by GL_2^+(Q), base change of R, Hecke correspondences.
kind: existence
paired-with: a basis with normalized leading terms is chosen data
equality: Equality of functions, equivalently of q-expansions at one cusp (q-expansion principle).
forgets-to: hecke-modules.hecke-module
parallel-routes: sections of ω^k on modular curves

### modular-forms.space-of-forms
kind: constructor
statement: Holomorphic f on H with f|_kγ = χ(γ)f and moderate growth at the cusps; subspaces of cusp forms S_k and Eisenstein forms E_k with M_k = S_k ⊕ E_k over C; weakly holomorphic versions; k ∈ Z any, zero for k < 0.
as-functor: Contravariant in Γ under inclusion; covariant in the character ring.
why: finite dimension uses compactness of X(Γ), from finite index
origin: native
compute: modular symbols, trace formulas or theta methods
engines: Sage: sage.modular.modform.constructor {ModularForms, CuspForms, EisensteinForms} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform), sage.modular.modform.space ModularFormsSpace, sage.modular.modform.space ModularFormsSpace.{cuspidal_submodule, eisenstein_submodule, basis, group, weight, character}
formal: mathlib ModularForm | mathlib CuspForm | mathlib SlashInvariantForm
needs: arithmetic-subgroups.subgroup dirichlet-characters.character
test: M_2(SL_2(Z)) = 0; not: M_k(Γ,χ) ≠ 0 when χ(−1) ≠ (−1)^k and −I ∈ Γ.
from: cap:modfrm.modular-forms; Sage names of the same operation: modular.modform.ambient* * modular.modform.space * modular.modform.submodule * modular.modform.constructor * modular.modform.cuspidal_submodule *

### modular-forms.dimensions
kind: method
statement: Dimension formulas of M_k, S_k, E_k, new parts, with character (Cohen–Oesterlé), from Riemann–Roch for k ≥ 2; weight one needs actual computation; Sturm bound k·μ/12.
as-functor: Numerical functions of (Γ,k,χ).
why: finite index; k = 1 has no closed formula
origin: native
compute: sums over cusps and elliptic points
engines: Sage: sage.modular.dims {dimension_cusp_forms, dimension_eis, dimension_modular_forms, dimension_new_cusp_forms, sturm_bound, CohenOesterle} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.arithgroup.arithgroup_generic ArithmeticSubgroup.{dimension_cusp_forms, dimension_modular_forms, dimension_eis, sturm_bound} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/arithgroup)
formal: mathlib ModularForm.dimension_level_one, ModularForm.levelOne_odd_weight_rank_zero, ModularForm.rank_eq_one_add_rank_cuspForm, ModularForm.sturm_bound_levelOne (level one over ℂ) ; new for higher level, characters and new parts
needs: modular-forms.space-of-forms arithmetic-subgroups.elliptic-points-and-genus
test: dim S_12(SL_2(Z)) = 1; not: dim S_k(Γ) is given by the same formula in weight 1.
from: cap:modfrm.modular-forms cap:recon-arithgroup.documented-source-families; Sage names of the same operation: modular.dims *

### modular-forms.q-expansion
kind: functor
statement: Injective map f ↦ Σ a_n q^{n/w} into power series at a cusp; coefficients, valuation, forms determined by a_n up to the Sturm bound; echelon and integral bases of q-expansions.
as-functor: Natural in R; the q-expansion principle gives M_k(Γ;R) as those with coefficients in R for suitable Γ.
why: the Sturm bound uses finite index
origin: native
compute: linear algebra on truncated series
engines: Sage: sage.modular.modform.element ModularForm_abstract.{q_expansion, qexp, padded_list, valuation} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform), sage.modular.modform.space ModularFormsSpace.{q_expansion_basis, q_echelon_basis, q_integral_basis, integral_basis, find_in_space}
formal: mathlib UpperHalfPlane.qExpansion, ModularForm.qExpansionAlgHom, ModularForm.qExpansionAlgHom_injective, ModularForm.hasSum_qExpansion, ModularForm.sturm_bound_levelOne (the bound in level one) ; new for other cusps, for the Sturm bound of higher level and for echelon and integral bases
needs: modular-forms.space-of-forms power-series-rings.power-series-ring
test: E_4² = E_8 checked on the constant coefficient; not: two forms with equal first coefficient are equal.
from: cap:modfrm.modular-forms

### modular-forms.eisenstein-series
kind: constructor
statement: E_k^{ψ,φ,t} for pairs of primitive characters: constant term plus Σ (Σ_{d|n} ψ(n/d)φ(d)d^{k−1})q^{tn}; E_2^{(t)} = E_2(q) − tE_2(q^t); parameters enumerated; normalized level one series.
as-functor: Basis of E_k(Γ_1(N)) indexed by triples; Galois equivariant.
why: convergence for k ≥ 3 as lattice sums; k = 1, 2 by Hecke regularization
origin: native
compute: divisor sums with Bernoulli numbers
engines: Sage: sage.modular.modform.eis_series {eisenstein_series_qexp, compute_eisenstein_params} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform), sage.modular.modform.element EisensteinSeries, sage.modular.modform.eisenstein_submodule EisensteinSubmodule_params.{eisenstein_series, parameters}
formal: mathlib ModularForm.eisensteinSeriesMF (level N, weight at least 3, by a vector modulo N), ModularForm.E, EisensteinSeries.q_expansion_bernoulli (level one), EisensteinSeries.E2 ; new for series attached to pairs of characters and for their q-expansions
needs: modular-forms.q-expansion dirichlet-characters.bernoulli
test: E_4 = 1 + 240Σσ_3(n)q^n; not: E_2 is a modular form of weight 2 for SL_2(Z).
from: cap:modfrm.modular-forms; Sage names of the same operation: modular.modform.eis_series * modular.modform.eis_series_cython * modular.modform.eisenstein_submodule *

### modular-forms.special-forms
kind: constructor
statement: Δ = q Π(1−q^n)^{24}, j invariant, Victor Miller basis of level one, theta series of θ and θ_2, theta series of binary forms, half-integral weight basis by dividing with θ.
as-functor: Elements with integral expansions, defined over Z.
why: weight half-integral requires 4 | N
origin: native
compute: product and lacunary series
engines: Sage: sage.modular.modform.vm_basis {victor_miller_basis, delta_qexp} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform), sage.modular.modform.j_invariant j_invariant_qexp, sage.modular.modform.theta {theta_qexp, theta2_qexp}, sage.modular.modform.half_integral half_integral_weight_modform_basis, sage.modular.modform.l_series_gross_zagier_coeffs bqf_theta_series
formal: mathlib ModularForm.discriminant, ModularForm.discriminant_eq_q_prod, jacobiTheta ; new for the j function, the Victor Miller basis, theta series of forms and half-integral weight
needs: modular-forms.q-expansion
test: Δ = (E_4³ − E_6²)/1728; not: j is a holomorphic modular form of weight 0.
from: cap:modfrm.modular-forms; Sage names of the same operation: modular.modform.l_series_gross_zagier_coeffs * modular.modform.vm_basis *

### modular-forms.eta-quotients
kind: constructor
statement: Π_{d|N} η(dτ)^{r_d}, the group of those that are functions on X_0(N) (Σr_d = 0, Σ d r_d ≡ Σ (N/d)r_d ≡ 0 mod 24, Π d^{r_d} a square), order at each cusp, polynomial relations.
as-functor: Homomorphism from the lattice of exponents to units on the open curve, with divisor map to cuspidal divisors.
why: finitely many divisors of N give a finite rank lattice
origin: native
compute: linear congruences
engines: Sage: sage.modular.etaproducts {EtaGroup, EtaProduct, EtaGroupElement, CuspFamily, AllCusps, eta_poly_relations} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.etaproducts EtaGroupElement.{divisor, order_at_cusp, q_expansion}
formal: mathlib ModularForm.eta (the function), ModularForm.discriminant_eq_q_prod (its 24-th power) ; new for quotients, their level, orders and relations
needs: modular-forms.q-expansion arithmetic-subgroups.cusps
test: (η(τ)/η(2τ))^{24} is a function on X_0(2); not: η(τ)² is a form on SL_2(Z) with trivial character.
from: cap:modfrm.modular-forms; Sage names of the same operation: modular.etaproducts *

### modular-forms.hecke-operators
kind: method
statement: T_n on q-expansions: a_m(T_nf) = Σ_{d|(m,n)} χ(d)d^{k−1}a_{mn/d²}, action on a basis, matrices, newform theory; numerical eigenforms as an approximate method.
as-functor: Hecke module structure; normalized eigenforms satisfy a_n = eigenvalue.
why: truncation precision must exceed n times the Sturm bound
origin: native
compute: apply to an echelon basis
engines: Sage: sage.modular.modform.hecke_operator_on_qexp {hecke_operator_on_qexp, hecke_operator_on_basis} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform), sage.modular.modform.numerical NumericalEigenforms
formal: mathlib HeckeRing (the abstract ring of double cosets) ; new for the operators on modular forms
needs: hecke-modules.hecke-module modular-forms.q-expansion
test: T_2Δ = −24Δ; not: products of eigenforms are always eigenforms.
from: cap:modfrm.modular-forms; Sage names of the same operation: modular.modform.numerical *

### modular-forms.newforms
kind: method
statement: Normalized simultaneous eigenforms orthogonal to old forms, coefficient field, Galois conjugates, minimal twist, complex multiplication, Atkin–Lehner eigenvalues, attached simple abelian variety factor in weight 2; labels.
as-functor: Finite Galois set of newforms of given level, weight, character.
why: finite dimension and semisimplicity over characteristic 0
origin: native
compute: decompose the new subspace of modular symbols
engines: Sage: sage.modular.modform.constructor {Newforms, Newform} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform), sage.modular.modform.element Newform, sage.modular.modform.element Newform.{hecke_eigenvalue_field, minimal_twist, atkin_lehner_eigenvalue, twist, abelian_variety, modular_symbols}, sage.modular.modform.element ModularForm_abstract.{has_cm, cm_discriminant}
formal: new
needs: modular-forms.hecke-operators hecke-modules.eigenvalues
test: level 11 weight 2 has one newform, attached to the isogeny class of X_0(11); not: every newform has rational coefficients.
from: cap:modfrm.modular-forms; Sage names of the same operation: modular.modform.element * modular.buzzard *

### modular-forms.operations
kind: functor
statement: Product M_k × M_l → M_{k+l}, slash action, twist by a character, Serre derivative ∂f = qf' − (k/12)E_2f of weight k+2, symmetric square and Petersson norm, evaluation at τ, period integrals.
as-functor: Graded ring structure; Serre derivative is a derivation of degree 2.
why: the Petersson pairing converges when one form is cuspidal
origin: native
compute: power series; integration along paths
engines: Sage: sage.modular.modform.element ModularForm_abstract.{serre_derivative, eval_at_tau, petersson_norm, period, symsquare_lseries, lseries} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform), sage.modular.modform.element ModularFormElement.twist
formal: mathlib ModularForm.mul, SlashAction, Derivative.serreDerivativeMF, UpperHalfPlane.petersson ; new for twists, the symmetric square, the Petersson norm and period integrals
needs: modular-forms.q-expansion
test: ∂E_4 = −E_6/3; not: the ordinary derivative of a modular form of non-zero weight is modular.
from: cap:modfrm.modular-forms

### modular-forms.graded-ring
kind: functor
statement: M_*(Γ;R) = ⊕ M_k as a graded ring, generators and relations, cuspidal ideal; M_*(SL_2(Z);Q) = Q[E_4,E_6]; generators in weight at most 6 for congruence groups in many cases by Rustom's bounds.
as-functor: Contravariant lax functor in Γ to graded commutative rings.
why: finite generation from ampleness of ω on a compact curve
origin: native
compute: linear algebra weight by weight
engines: Sage: sage.modular.modform.ring ModularFormsRing (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform), sage.modular.modform.ring ModularFormsRing.{gen_forms, q_expansion_basis, cuspidal_ideal_generators, modular_forms_of_weight}, sage.modular.modform.element GradedModularFormElement
formal: mathlib ModularForm.instGCommRing, ModularForm.mvPolynomialEquiv, ModularForm.adjoin_E₄_E₆_eq_top (level one over ℂ) ; new over ℚ and other rings and for higher level
needs: modular-forms.operations
test: M_12 has dimension 2 with basis E_4³, E_6²; not: M_*(SL_2(Z);Z) is generated by E_4 and E_6.
from: cap:modfrm.modular-forms; Sage names of the same operation: modular.modform.ring *

### modular-forms.quasimodular
kind: functor
statement: Quasimodular forms QM_*(Γ) = M_*(Γ)[E_2], depth filtration, closed under D = q d/dq; homogeneous components, structure as polynomials in E_2 with modular coefficients.
as-functor: Functor in Γ (inclusions); the smallest D-closed subring of holomorphic functions containing M_* and E_2.
why: characteristic 0 for the denominator 12
origin: native
compute: Ramanujan's equations
engines: Sage: sage.modular.quasimodform.ring QuasiModularForms (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/quasimodform), sage.modular.quasimodform.element QuasiModularFormsElement, sage.modular.quasimodform.element QuasiModularFormsElement.{derivative, depth, homogeneous_components, polynomial, serre_derivative, is_modular_form}, sage.modular.quasimodform.ring QuasiModularForms.{basis_of_weight, quasimodular_forms_of_weight}
formal: mathlib EisensteinSeries.E2, Derivative.normalizedDerivOfComplex, Derivative.normalizedDerivOfComplex_E₂, Derivative.normalizedDerivOfComplex_E₄, Derivative.normalizedDerivOfComplex_E₆ (Ramanujan's formulas) ; new for the ring of quasimodular forms and its depth filtration
needs: modular-forms.graded-ring
test: DE_2 = (E_2² − E_4)/12; not: D preserves depth (DE_4 = (E_2E_4 − E_6)/3 has depth 1).
from: cap:modfrm.quasimodular-forms; Sage names of the same operation: modular.quasimodform.* *

### modular-forms.gross-zagier-l-series
kind: constructor
statement: f = Σa_nq^n ∈ S_2(Γ_0(N)) a newform, K imaginary quadratic of discriminant D prime to N, ε = (D/·), 𝒜 an ideal class of K, r_𝒜(n) the number of integral ideals of norm n in 𝒜. L_𝒜(f,s) = (Σ_{(n,DN)=1} ε(n)n^{1−2s})·Σ_{n≥1} a_n r_𝒜(n)n^{−s} for Re s > 3/2. Entire; Λ(s) = (N|D|)^s(2π)^{−2s}Γ(s)²L_𝒜(f,s) satisfies Λ(2−s) = −ε(N)Λ(s). For a character χ of Cl(K), Σ_𝒜 χ(𝒜)L_𝒜(f,s) = L(f⊗θ_χ,s); L_𝒜 = L_{𝒜^{−1}}. If every prime of N splits in K, L_𝒜'(f,1) is a multiple of the height pairing of the f-parts of the Heegner divisors c and c^σ, σ the Artin symbol of 𝒜 (Gross–Zagier).
as-functor: Function on newforms × ideal classes, invariant under 𝒜 ↦ 𝒜^{−1}.
why: D prime to N in the stated functional equation: for common factors the conductor and sign change; imaginary K: r_𝒜(n) is then, up to the number of units of K, a coefficient of the weight one theta series of a definite binary form
origin: native
compute: coefficients exactly from a_n and the reduced binary form of 𝒜; values and Taylor coefficients to a stated error, with about N|D| coefficients
engines: Sage: GrossZagierLseries (https://github.com/sagemath/sage/blob/10.9/src/sage/modular/modform/l_series_gross_zagier.py)
formal: mathlib ModularForm.L, ModularForm.Λ (L-function and completed L-function of a modular form for an arithmetic subgroup) ; new for the series twisted by an ideal class, its functional equation and the formula
needs: modular-forms.newforms l-functions.values binary-quadratic-forms.to-ideals
test: class number 1: L_𝒜(f,s) = L(f,s)·L(f⊗ε,s). not: every L_𝒜(f,s) has an Euler product.
from: m:tail-misc:gross_zagier_lseries

### modular-forms.weight-one
kind: method
statement: χ a Dirichlet character mod N with values in a field k of characteristic 0. S_1(N,χ) = 0 if χ(−1) = 1. Let χ(−1) = −1 and let V be the space of meromorphic g of weight 1 and character χ with gE ∈ S_2(Γ_0(N)) for all E ∈ E_1(N,χ̄) (modular ratios): finite-dimensional, computed from q-expansions up to a Sturm bound, and S_1(N,χ) ⊆ V. For a prime p ∤ N, S_1(N,χ) is the largest subspace W ⊆ V with T_pW ⊆ W (Hecke stability, Schaeffer). For H ≤ (ℤ/N)^×: S_1(Γ_H(N)) = ⊕S_1(N,χ) over χ trivial on H, and the dimension is the sum of the dimensions.
as-functor: χ ↦ S_1(N,χ), compatible with automorphisms of k and with extension of k.
why: characteristic 0: in characteristic p there are weight one forms that do not lift; p ∤ N: other operators can keep forms with poles; separate treatment because Riemann–Roch gives only dim S_1 − dim M_1
origin: native
compute: linear algebra on q-expansions over ℚ(χ)
engines: Sage: dimension_wt1_cusp_forms, hecke_stable_subspace (https://github.com/sagemath/sage/blob/10.9/src/sage/modular/modform/weight1.py); PARI: mfinit with weight 1 (https://pari.math.u-bordeaux.fr/dochtml/html/Modular_forms.html)
formal: new
needs: modular-forms.eisenstein-series modular-forms.hecke-operators modular-forms.dimensions modular-forms.q-expansion
test: N = 23, χ = (−23/·): dim S_1 = 1, spanned by η(z)η(23z). not: S_1(31,χ) = V for every odd χ mod 31.
from: m:tail-misc:weight_one
