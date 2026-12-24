# multiple-zeta-values: Multiple zeta values
objects: The graded Q-algebra of formal or motivic multiple zeta values, with evaluation to real numbers; indices are compositions with first part ≥ 2, or words in 0 and 1 for iterated integrals.
morphisms: Algebra maps commuting with the coaction of the mixed Tate Hopf algebra.
kind: existence
paired-with: a choice of algebra generators for the model of f-words is chosen data
equality: Equality in the motivic algebra; numerical equality of periods is conjecturally the same.
forgets-to: 035.forget-to-modules
parallel-routes: iterated integrals on P^1 ∖ {0,1,∞}

### multiple-zeta-values.values
kind: constructor
statement: ζ(n_1,…,n_k) = Σ_{m_1>…>m_k≥1} Π m_i^{−n_i} for n_1 ≥ 2, weight Σn_i, depth k; numerical values to any precision; iterated integral words and conversion with sign (−1)^depth; duality.
as-functor: Map from admissible compositions to R, weight graded.
why: convergence requires n_1 ≥ 2
origin: native
compute: acceleration of the series
engines: Sage: sage.modular.multiple_zeta {Multizeta, Multizetas, MultizetaValues, composition_to_iterated, iterated_to_composition, dual_composition} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.multiple_zeta Multizetas.Element.iterated
formal: mathlib riemannZeta (depth 1) ; new for the values of depth ≥ 2, iterated integral words and duality
needs: compositions.composition
test: ζ(2,1) = ζ(3); not: ζ(1,2) converges.
from: cap:modfrm.multiple-zeta-values; Sage names of the same operation: modular.multiple_zeta *

### multiple-zeta-values.products
kind: functor
statement: Stuffle product on compositions and shuffle product on words, both compatible with evaluation; regularized double shuffle relations; half-shuffle.
as-functor: Two algebra structures with one evaluation homomorphism.
why: words are finite so products are finite sums
origin: native
compute: recursion on words
engines: Sage: sage.modular.multiple_zeta Multizetas.half_product (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.multiple_zeta Multizetas_iterated.half_product, sage.modular.multiple_zeta All_iterated.Element.regularise
formal: new
needs: multiple-zeta-values.values
test: ζ(2)² = 2ζ(2,2)+ζ(4) = 4ζ(3,1)+2ζ(2,2); not: ζ(2)² = ζ(2,2).
from: cap:modfrm.multiple-zeta-values

### multiple-zeta-values.coaction
kind: method
statement: Motivic coproduct pieces D_r, isomorphism φ onto the shuffle algebra on odd letters f_3, f_5, … tensor Q[f_2], normalization by chosen generators, decomposition of an element in a basis, single valued version.
as-functor: Comodule structure over the motivic Lie coalgebra.
why: degree pieces have finite dimension d_k with d_k = d_{k−2}+d_{k−3}
origin: native
compute: recursive in weight, one rational constant determined numerically
engines: Sage: sage.modular.multiple_zeta Multizetas.{phi, basis_brown, basis_data} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.multiple_zeta Multizetas.Element.{phi, simplify, single_valued}, sage.modular.multiple_zeta Multizetas_iterated.D, sage.modular.multiple_zeta coproduct_iterator
formal: new
needs: multiple-zeta-values.products
test: ζ(n_i ∈ {2,3}) form a basis of the motivic algebra (Brown); not: dim in weight 5 is 3 (it is 2).
from: cap:modfrm.multiple-zeta-values
