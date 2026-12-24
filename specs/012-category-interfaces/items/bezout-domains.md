# bezout-domains: Bézout domains
objects: integral domains in which every finitely generated ideal is principal
morphisms: all morphisms of commutative rings
kind: existence
paired-with: normalized-gcd-domains gives the normal generator; the coefficients (u,v) are a further choice in bezout-domains.bezout-identity
equality: isomorphism of rings
forgets-to: bezout-domains.to-gcd-domains
parallel-routes: none

### bezout-domains.is-bezout
kind: decision
statement: (a,b) is principal for all a,b∈R; then all finitely generated ideals are, by induction. Equivalent: R is a GCD domain and gcd(a,b)∈(a,b).
as-functor: Closed under localisation, quotients by primes and filtered colimits along injections; not under R↦R[x] unless R is a field.
why: finitely generated: in the ring of algebraic integers the ideal of all 2^{1/n} is not principal
origin: native
compute: Noetherian Bézout domains are PIDs; valuation rings are Bézout
engines: none
formal: mathlib IsBezout ; IsBezout.iff_span_pair_isPrincipal
needs: gcd-domains.gcd 047.is-principal 047.is-finitely-generated
test: ℤ+xℚ[x] is Bézout and not Noetherian; not: ℤ[x] is Bézout.
from: Mathlib RingTheory/PrincipalIdealDomain ; Kaplansky, Commutative Rings

### bezout-domains.to-gcd-domains
kind: functor
statement: Full inclusion. In a Bézout domain gcd(a,b) generates (a,b), relatively prime = comaximal, and gcds are preserved by every morphism to a Bézout domain.
as-functor: On this subcategory gcd: R×R→R/R^× is natural for all morphisms, unlike for GCD domains.
why: Bézout source: k[x,y]→k[t], x,y↦t changes gcd(x,y)
origin: native
compute: nothing to compute
engines: none
formal: mathlib IsBezout.toGCDDomain ; new for the inclusion functor
needs: bezout-domains.is-bezout gcd-domains.gcd-preserving gcd-domains.coprimality
test: ℤ→F_p sends gcd(p,1)=1 to 1; not: gcd is natural for k[x,y]→k[t].
from: Mathlib RingTheory/PrincipalIdealDomain

### bezout-domains.bezout-identity
kind: map
statement: For a,b: (g,u,v) with g=gcd(a,b)=ua+vb. If g≠0, all solutions are (u+tb/g, v−ta/g), t∈R. For lists by iteration.
as-functor: A section of the torsor of solutions; no choice is natural in R.
why: Bézout; for a=b=0 any u,v
origin: native
compute: extended Euclid in Euclidean domains; ℤ: Lehmer; the least |u|≤|b/2g| is the usual choice
engines: Sage: xgcd (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: gcdx (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; GAP: Gcdex (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: bezout (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: gcdex (https://github.com/sympy/sympy/blob/master/sympy/polys/domains/domain.py) ; Macaulay2: gcdCoefficients (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib IsBezout.gcd_eq_sum ; Int.gcd_eq_gcd_ab
needs: bezout-domains.is-bezout generated-ideals.bezout-relation
test: xgcd(12,42)=(6,−3,1); not: x·u+y·v=1 is solvable in k[x,y].
from: cap:euclidean.xgcd m:rings:xgcd cap:polynomials.extended-gcd

### bezout-domains.linear-equation
kind: constructor
statement: ax+by=c (or Σa_ix_i=c) is solvable in R iff gcd|c; the solutions are a torsor under the kernel of (a_1..a_n), which is free of rank n−1 when the a_i are not all 0.
as-functor: Solution functor contravariant in the equation; base of the solution of linear systems through matrices-r.
why: Bézout for solvability by gcd; domain for rank n−1
origin: derived bezout-domains.bezout-identity
compute: iterated xgcd
engines: AbstractAlgebra: solve (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Solve.jl) ; PARI: matsolvemod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: diop_linear (https://github.com/sympy/sympy/blob/master/sympy/solvers/diophantine/diophantine.py)
formal: mathlib IsBezout.span_gcd, IsBezout.span_gcd_eq_span_gcd, Int.gcd_dvd_iff (two integers) ; new for n coefficients and the kernel of (a_1..a_n)
needs: bezout-domains.bezout-identity
test: 6x+10y=4 has (−1,1)+t(5,−3); not: 6x+10y=5 is solvable.
from: SymPy diop_linear ; Mathlib Data/Int/GCD

### bezout-domains.unimodular-completion
kind: theorem
statement: A vector (a_1..a_n) with gcd 1 is the first row of a matrix in GL_n(R); every finitely generated submodule of R^n is free; finitely generated torsion-free modules are free. Every matrix over R has a Hermite form.
as-functor: Bézout domains are the domains over which every row (a,b) is equivalent to (d,0).
why: Bézout: over k[x,y] the row (x,y) has gcd 1 and is no row of a matrix in GL_2; gcd=1: (2,4) over ℤ; n≥2, or a_1 a unit for n=1
origin: native
compute: product of 2×2 matrices [[u,v],[−b/g,a/g]]
engines: AbstractAlgebra: hnf_with_transform (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl) ; PARI: mathnf (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: hermite_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx)
formal: mathlib IsCoprime.exists_SL2_row (n=2), Submodule.nonempty_basis_of_pid, Module.free_of_finite_type_torsion_free' (principal ideal domains) ; new for Bézout domains and the Hermite form
needs: bezout-domains.bezout-identity matrices-r.matrix 025.free
test: (2,3) completes to [[2,3],[1,2]], det 1; not: (2,4) is a row of a matrix in GL_2(ℤ).
from: Kaplansky, Elementary divisors and modules

### bezout-domains.is-valuation-ring
kind: decision
statement: For all a,b: a|b or b|a; iff ideals are totally ordered; iff R is a local Bézout domain; iff x∈R or x^{-1}∈R for each x∈Frac(R)^×.
as-functor: Valuation rings of K correspond to equivalence classes of valuations on K (valued-fields.valuation-subring).
why: local: ℤ is Bézout and not a valuation ring
origin: native
compute: compare valuations
engines: none
formal: mathlib ValuationRing ; ValuationRing.iff_local_bezout_domain
needs: bezout-domains.is-bezout local-rings.is-local 023.fraction-field
test: ℤ_(p) is a valuation ring; not: k[x,y]_{(x,y)} is.
from: Mathlib RingTheory/Valuation/ValuationRing
