# drinfeld-modular-forms: Drinfeld modular forms
objects: Triples (Γ,k,m): Γ a congruence subgroup of GL_r(F_q[T]), weight k ≥ 0 and type m modulo q−1; rigid analytic functions on the Drinfeld period domain with automorphy and holomorphy at the cusps.
morphisms: Inclusions of groups; multiplication; Hecke correspondences.
kind: existence
paired-with: normalized generators
equality: Equality of forms, by expansion at infinity.
forgets-to: 035.forget-to-modules
parallel-routes: modular-forms in positive characteristic

### drinfeld-modular-forms.gamma0
kind: constructor
statement: Γ_0(𝔫) ⊂ GL_2(F_q[T]) of matrices with lower left entry in 𝔫; index Π over primes, cusps, genus of the Drinfeld modular curve X_0(𝔫) by Gekeler's formula, elements with inverse.
as-functor: Contravariant in 𝔫 under divisibility.
why: A/𝔫 is finite, so the index is finite
origin: native
compute: product formula over prime divisors
engines: Sage: sage.modular.drinfeld_modform.congroup_gamma0 {Gamma0_drinfeld, Gamma0Element} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/drinfeld_modform), sage.modular.drinfeld_modform.congroup_gamma0 Gamma0_drinfeld.{index, ncusps, genus, level}
formal: new
needs: matrix-groups.matrix-group
test: for prime 𝔫 of degree d the index is q^d + 1; not: the genus of X_0(𝔫) is positive for deg 𝔫 = 1.
from: cap:drinfeld-modular.drinfeld-congruence-subgroups; Sage names of the same operation: modular.drinfeld_modform.congroup_gamma0 *

### drinfeld-modular-forms.ring-of-forms
kind: functor
statement: For GL_r(F_q[T]) the ring of forms of type 0 is C_∞[g_1,…,g_r] with g_i of weight q^i − 1 from the universal lattice; with types, g_r = ± h^{q−1}; graded pieces, homogeneous components, basis of given weight, weight and type.
as-functor: Graded commutative algebra; coefficient forms are universal coefficients of φ_a.
why: finite generation from the moduli interpretation
origin: native
compute: count monomials of given weight
engines: Sage: sage.modular.drinfeld_modform.ring DrinfeldModularForms (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/drinfeld_modform), sage.modular.drinfeld_modform.ring DrinfeldModularForms.{basis_of_weight, coefficient_forms, coefficient_form, gen}, sage.modular.drinfeld_modform.element DrinfeldModularFormsElement, sage.modular.drinfeld_modform.element DrinfeldModularFormsElement.{weight, type, homogeneous_components}
formal: new
needs: drinfeld-modular-forms.gamma0 drinfeld-modules.exponential-and-logarithm 022.polynomial-ring
test: in rank 2, g has weight q−1 and Δ weight q²−1; not: there is a non-zero form of type 0 for GL_2(A) whose weight is not divisible by q−1.
from: cap:drinfeld-modular.drinfeld-congruence-subgroups cap:drinfeld-modular.drinfeld-modular-forms; Sage names of the same operation: modular.drinfeld_modform.* *
