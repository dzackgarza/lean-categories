# dirichlet-characters: Dirichlet characters
objects: Triples (N, R, χ) with N ≥ 1, R a commutative ring and χ: (Z/N)^× → R^× a group homomorphism, extended by 0 to Z/N.
morphisms: For fixed N and R the characters form a group; varying N along divisibility and R along ring maps gives a functor (N,R) ↦ Hom((Z/N)^×,R^×).
kind: existence
paired-with: generators of (Z/N)^× and a root of unity used to list characters are chosen data
equality: Equality of functions at the same modulus; equality of primitive characters is weaker.
forgets-to: 013.forget-to-monoids
parallel-routes: finite order Hecke characters of Q

### dirichlet-characters.character
kind: constructor
statement: Values on a generating set of (Z/N)^×, or by Conrey number; evaluation, trivial character, product, inverse, conjugate, order, kernel, values on units; the full group with exponent and enumeration.
as-functor: Hom((Z/−)^×, −^×), contravariant in Z/N, covariant in R.
why: the group of characters into a field is finite of order at most φ(N); over a general ring it can be infinite
origin: native
compute: discrete logarithm in (Z/N)^×
engines: Sage: sage.modular.dirichlet {DirichletCharacter, DirichletGroup_class, trivial_character} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.dirichlet DirichletCharacter.{values, values_on_gens, kernel, multiplicative_order, bar, conrey_number}, sage.modular.dirichlet DirichletGroup_class.{order, unit_gens, exponent}
formal: mathlib DirichletCharacter, MulChar.equivToUnitHom (values on units), DirichletCharacter.card_eq_totient_of_hasEnoughRootsOfUnity ; new for generators and Conrey numbers
needs: 001.hom-set 005.cardinality
test: there are φ(N) characters modulo N over an algebraically closed field of characteristic 0; not: the group of complex characters modulo 8 is cyclic.
from: cap:modfrm.dirichlet-characters; Sage names of the same operation: modular.dirichlet *

### dirichlet-characters.conductor
kind: method
statement: Least divisor M of N through which χ factors, primitive character, extension to a multiple of the modulus, restriction to a divisor when allowed, local decomposition χ = Π χ_p by prime powers.
as-functor: Colimit over N of the character groups; the conductor picks the minimal stage.
why: finite divisor set of N
origin: native
compute: test χ on units congruent to 1 modulo M
engines: Sage: sage.modular.dirichlet DirichletCharacter.{conductor, primitive_character, is_primitive, extend, restrict, decomposition} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular)
formal: mathlib DirichletCharacter.conductor, DirichletCharacter.primitiveCharacter, DirichletCharacter.changeLevel, DirichletCharacter.FactorsThrough ; new for the decomposition by prime powers
needs: dirichlet-characters.character
test: an odd-modulus primitive quadratic character has square-free conductor; not: the product of two primitive characters is primitive.
from: cap:modfrm.dirichlet-characters

### dirichlet-characters.parity
kind: decision
statement: For values in a domain, even or odd as χ(−1) = ±1; real and quadratic characters, Kronecker characters (d/·) of discriminants and upside-down version, Galois orbit over a base field, fixed field in the cyclotomic field.
as-functor: Map to ±1 is a homomorphism natural in N; Galois group of the value field acts.
why: domain: in Z/8 the unit 3 has square 1, so χ(−1) = 3 is possible; real primitive characters are parametrized by fundamental discriminants
origin: native
compute: Jacobi symbols
engines: Sage: sage.modular.dirichlet DirichletCharacter.{is_even, is_odd, galois_orbit, fixed_field, fixed_field_polynomial} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular), sage.modular.dirichlet {kronecker_character, kronecker_character_upside_down}, sage.modular.dirichlet DirichletGroup_class.galois_orbits
formal: mathlib DirichletCharacter.Even, DirichletCharacter.Odd, DirichletCharacter.even_or_odd, MulChar.IsQuadratic ; new for Kronecker characters, Galois orbits and the fixed field
needs: dirichlet-characters.conductor
test: (−4/·) is odd; not: every quadratic character is even.
from: cap:modfrm.dirichlet-characters

### dirichlet-characters.gauss-sums
kind: method
statement: g(χ) = Σ χ(a)ζ^{a}, twisted by a residue; |g|² = N for primitive χ; Jacobi sums J(χ,ψ) = Σ χ(a)ψ(1−a); Kloosterman sums; numerical versions in an interval field.
as-functor: Natural under ring maps that preserve the chosen root of unity.
why: finite sums over Z/N
origin: native
compute: direct sum in a cyclotomic field
engines: Sage: sage.modular.dirichlet DirichletCharacter.{gauss_sum, gauss_sum_numerical, jacobi_sum, kloosterman_sum, kloosterman_sum_numerical} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular)
formal: mathlib gaussSum, gaussSum_mulShift_of_isPrimitive (twist by a residue, primitive χ mod N), gaussSum_mul_gaussSum_eq_card (g(χ)g(χ̄) = q over a finite field), jacobiSum ; new for |g|² = N modulo composite N, Kloosterman sums and numerical values
needs: dirichlet-characters.character
test: g(χ)² = 5 for the quadratic character mod 5; not: |g(χ)|² = N for imprimitive χ.
from: cap:modfrm.dirichlet-characters

### dirichlet-characters.bernoulli
kind: method
statement: Generalized Bernoulli numbers B_{k,χ} from Σ χ(a) t e^{at}/(e^{Nt}−1), special values L(1−k,χ) = −B_{k,χ}/k, algebraic values and parity vanishing.
as-functor: Homogeneous under automorphisms of the value ring.
why: the value ring must contain Q; the sum over a mod N is finite
origin: native
compute: recurrence or power series
engines: Sage: sage.modular.dirichlet DirichletCharacter.{bernoulli, lfunction} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular)
formal: mathlib DirichletCharacter.LFunction | new generalized Bernoulli numbers
needs: dirichlet-characters.character combinatorial-numbers.counting-numbers l-functions.dirichlet
test: B_{1,(−4/·)} = −1/2; not: B_{k,χ} is non-zero when the parities of χ and k differ, for non-trivial χ.
from: cap:modfrm.dirichlet-characters
