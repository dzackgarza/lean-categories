# hecke-triangle-groups: Hecke triangle groups and their forms
objects: Groups G_n = ⟨S,T_λ⟩ ⊂ PSL_2(R) with S = [0,−1;1,0], T_λ = [1,λ;0,1], λ = 2cos(π/n), 3 ≤ n ≤ ∞; with form spaces of weight k and multiplier ε over G_n.
morphisms: Identities of parameters; conjugations; inclusions of form spaces by analytic type (cusp ⊂ holomorphic ⊂ weakly holomorphic ⊂ meromorphic, and quasi versions).
kind: existence
paired-with: transfinite diameter normalization d is chosen or kept as a formal parameter
equality: Equality of matrices up to sign; forms by their expression as rational functions in three generators.
forgets-to: matrix-groups.matrix-group
parallel-routes: none (for n = 3 the entries are those of modular-forms)

### hecke-triangle-groups.group
kind: constructor
statement: The group with generators over Z[λ], presentation S² = 1 and, for n finite, U^n = 1, U = T_λS (free product Z/2 * Z/n; Z/2 * Z for n = ∞), fundamental domain, reduction of a point, words in S and T, arithmetic exactly for n = 3, 4, 6, ∞.
as-functor: Discrete subgroup of PSL_2(R); no maps between different n in general.
why: n finite or infinite; discreteness from Poincaré's polygon theorem
origin: native
compute: reduce by translations and S
engines: Sage: sage.modular.modform_hecketriangle.hecke_triangle_groups HeckeTriangleGroup (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform_hecketriangle), sage.modular.modform_hecketriangle.hecke_triangle_groups HeckeTriangleGroup.{get_FD, in_FD, is_arithmetic, lam, rho, dvalue}, sage.modular.modform_hecketriangle.hecke_triangle_group_element HeckeTriangleGroupElement.{word_S_T, acton}
formal: mathlib ModularGroup.fd, ModularGroup.exists_smul_mem_fd (fundamental domain, n = 3 only) ; lean-categories ModularGroup.sl2zPresentation (presentation for SL_2(ℤ), n = 3 only) ; new for general n
needs: matrix-groups.matrix-group
test: G_3 = PSL_2(Z); not: G_5 is commensurable with PSL_2(Z).
from: cap:modfrm.hecke-triangle-groups; Sage names of the same operation: modular.modform_hecketriangle.hecke_triangle_groups *

### hecke-triangle-groups.elements
kind: method
statement: Elliptic, parabolic, hyperbolic type, trace, discriminant, fixed points, primitive part and power, λ-continued fractions, reduced and simple elements, conjugacy class number for a discriminant, rational period functions, linking number.
as-functor: Conjugation invariants, except reducedness.
why: finitely many reduced elements for a given discriminant
origin: native
compute: λ-continued fraction algorithm
engines: Sage: sage.modular.modform_hecketriangle.hecke_triangle_group_element HeckeTriangleGroupElement.{conjugacy_type, discriminant, fixed_points, primitive_part, primitive_power, continued_fraction, is_reduced, is_simple, linking_number, rational_period_function, block_decomposition} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform_hecketriangle), sage.modular.modform_hecketriangle.hecke_triangle_groups HeckeTriangleGroup.{class_number, class_representatives, reduced_elements}
formal: mathlib Matrix.IsElliptic, Matrix.IsParabolic, Matrix.IsHyperbolic, Matrix.GeneralLinearGroup.parabolicFixedPoint ; new for primitive parts, λ-continued fractions, reducedness and class numbers
needs: hecke-triangle-groups.group continued-fractions.expansion
test: T_λ is parabolic; not: every hyperbolic element is primitive.
from: cap:modfrm.hecke-triangle-groups; Sage names of the same operation: modular.modform_hecketriangle.hecke_triangle_group_element *

### hecke-triangle-groups.form-ring
kind: functor
statement: Ring of forms: for n finite the ring of holomorphic forms over C is C[f_ρ,f_i], f_ρ, f_i algebraically independent of weights 4/(n−2) and 2n/(n−2) and value 1 at the cusp; f_∞ = d·(f_ρ^n − f_i²) is the cusp form of weight 4n/(n−2) with leading coefficient 1; adjoining E_2 gives quasi forms; analytic type tracked.
as-functor: Lattice of analytic types to subrings of a rational function field.
why: n finite for the polynomial ring in two generators; n = ∞ treated separately
origin: native
compute: compute in Q(x,y,z) with d
engines: Sage: sage.modular.modform_hecketriangle.constructor {FormsRing, FormsSpace} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform_hecketriangle), sage.modular.modform_hecketriangle.abstract_ring FormsRing_abstract.{f_rho, f_i, f_inf, E2, E4, E6, j_inv, J_inv, Delta, diff_alg}, sage.modular.modform_hecketriangle.graded_ring_element FormsRingElement, sage.modular.modform_hecketriangle.analytic_type AnalyticType
formal: mathlib ModularForm.mvPolynomialEquiv (the ring is ℂ[E₄,E₆]), ModularForm.discriminant_eq_E₄_cube_sub_E₆_sq_graded (n = 3 only) ; new for n ≠ 3 and quasi forms
needs: hecke-triangle-groups.group modular-forms.graded-ring
test: for n = 3 the generators are E_4 and E_6, d = 1/1728 and f_∞ = Δ; not: all weights are integers for n = 5.
from: cap:modfrm.hecke-triangle-groups; Sage names of the same operation: modular.modform_hecketriangle.abstract_ring * modular.modform_hecketriangle.graded_ring* * modular.modform_hecketriangle.analytic_type * modular.modform_hecketriangle.functors * modular.modform_hecketriangle.constructor *

### hecke-triangle-groups.form-spaces
kind: method
statement: Space of given weight and multiplier with dimension, basis F_{l,m} with prescribed q-expansion, Faber polynomials, coordinates, construction of a form from its Laurent coefficients, rationalization with respect to d.
as-functor: Graded pieces; inclusion functors in analytic type.
why: holomorphic and cusp spaces have finite dimension; weakly holomorphic ones do not
origin: native
compute: division by powers of f_∞ and J-polynomials
engines: Sage: sage.modular.modform_hecketriangle.abstract_space FormsSpace_abstract.{F_basis, faber_pol, q_basis, construct_form, weight_parameters, rationalize_series, quasi_part_dimension} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform_hecketriangle), sage.modular.modform_hecketriangle.space {ModularForms, CuspForms, QuasiModularForms, WeakModularForms}, sage.modular.modform_hecketriangle.subspace ModularFormsSubSpace
formal: mathlib ModularForm.dimension_level_one (n = 3, even weight) ; new for n ≠ 3, the bases F_{l,m} and Faber polynomials
needs: hecke-triangle-groups.form-ring
test: for each m ≥ −l there is a unique weakly holomorphic F with q^{−m} + O(q^{l+1}); not: weakly holomorphic spaces have finite dimension.
from: cap:modfrm.hecke-triangle-groups; Sage names of the same operation: modular.modform_hecketriangle.abstract_space * modular.modform_hecketriangle.space * modular.modform_hecketriangle.subspace * modular.modform_hecketriangle.element *

### hecke-triangle-groups.series-and-operators
kind: method
statement: q-expansions of generators from hypergeometric series with rational coefficients in q/d, derivative, Serre derivative, order at i, ρ, ∞, numerical evaluation with reduction to the fundamental domain, L-series of a cusp form.
as-functor: Derivation on the quasi ring.
why: convergence for |q| < 1
origin: native
compute: invert the Schwarz triangle map series
engines: Sage: sage.modular.modform_hecketriangle.series_constructor MFSeriesConstructor (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modform_hecketriangle), sage.modular.modform_hecketriangle.graded_ring_element FormsRingElement.{q_expansion, derivative, serre_derivative, order_at, evaluate}, sage.modular.modform_hecketriangle.element FormsElement.lseries
formal: mathlib ordinaryHypergeometric (the series ₂F₁), ModularForm.qExpansion_eq_qExpansion_discriminant_mul (n = 3) ; new for the q-expansions of the generators for general n and the operators on their ring
needs: hecke-triangle-groups.form-ring
test: for n = 3, d = 1/1728; not: d is rational for n = 5.
from: cap:modfrm.hecke-triangle-groups; Sage names of the same operation: modular.modform_hecketriangle.series_constructor *
