# hypergeometric-motives: Hypergeometric motives
objects: Pairs of disjoint multisets α, β of n rationals mod 1, each stable under Gal(Q̄/Q), with a parameter t ∈ Q ∖ {0,1}; equivalently pairs of coprime products of cyclotomic polynomials of equal degree.
morphisms: Swap (α,β,t) ↦ (β,α,1/t), twist by 1/2, equalities of the realizations.
kind: existence
paired-with: gamma vector with fixed order
equality: Equality of multisets with parameter.
forgets-to: none
parallel-routes: local systems of generalized hypergeometric differential equations

### hypergeometric-motives.data
kind: constructor
statement: Conversion among α/β, cyclotomic data and gamma vectors, zigzag function, Hodge numbers and weight, primitivity, wild primes, sign, enumeration in given degree and weight, defining polynomials and canonical varieties.
as-functor: Isomorphisms of combinatorial encodings.
why: finite n
origin: native
compute: counting with the zigzag function
engines: Sage: sage.modular.hypergeometric_motive {HypergeometricData, cyclotomic_to_gamma, alpha_to_cyclotomic, possible_hypergeometric_data} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.hypergeometric_motive HypergeometricData.{hodge_numbers, weight, zigzag, gamma_list, wild_primes, canonical_scheme, twist, swap_alpha_beta, is_primitive}
formal: mathlib Polynomial.cyclotomic ; new for pairs of coprime products of cyclotomic polynomials of equal degree and for all invariants
needs: none
test: α = (1/2,1/2), β = (0,0) has Hodge numbers 1,1; not: α and β may share an element.
from: cap:modfrm.hypergeometric-motives; Sage names of the same operation: modular.hypergeometric_motive *

### hypergeometric-motives.traces-and-euler-factors
kind: method
statement: Finite hypergeometric sums H_q(t) by Gauss sums or the p-adic Gross–Koblitz formula, Euler factor at good p, tame primes, sign of the functional equation, L-function.
as-functor: Frobenius characteristic polynomial, multiplicative in unramified extensions.
why: finite field sums; wild primes excluded from the general formula
origin: native
compute: traces over F_{p^r} with Newton's identities and the functional equation
engines: Sage: sage.modular.hypergeometric_motive HypergeometricData.{H_value, padic_H_value, euler_factor, euler_factor_tame_contribution, lfunction, sign} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.hypergeometric_misc hgm_coeffs
formal: mathlib gaussSum (Gauss sums of a multiplicative and an additive character) ; new for hypergeometric sums, for the p-adic formula and for Euler factors
needs: hypergeometric-motives.data dirichlet-characters.gauss-sums l-functions.motivic
test: for α = (1/2,1/2), β = (0,0) the factor is that of a Legendre elliptic curve up to twist; not: the Euler factor at a wild prime is given by H_p.
from: cap:modfrm.hypergeometric-motives; Sage names of the same operation: modular.hypergeometric_misc *
