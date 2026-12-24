# noetherian-rings: Commutative Noetherian rings
objects: commutative rings in which every ideal is finitely generated
morphisms: all morphisms of commutative rings (full subcategory)
kind: existence
paired-with: both-none; a generating family of each ideal is chosen in generated-ideals
equality: isomorphism of commutative rings
forgets-to: noetherian-rings.to-commutative-rings
parallel-routes: none

### noetherian-rings.is-noetherian
kind: decision
statement: Equivalent: every ideal is finitely generated; every ascending chain of ideals is stationary; every nonempty set of ideals has a maximal element (dependent choice).
as-functor: Property of objects, invariant under isomorphism; closed under quotients, localisations, finite products, not under subrings or infinite products.
why: subring: k[x,xy,xy²,…]⊂k[x,y] is not Noetherian
origin: native
compute: certified by a construction from a field, ℤ or a PID through noetherian-rings.hilbert-basis; undecidable from an arbitrary presentation
engines: Sage: is_noetherian (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx) ; AbstractAlgebra: is_noetherian (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Module.jl)
formal: mathlib IsNoetherianRing, isNoetherianRing_iff_ideal_fg, monotone_stabilizes_iff_noetherian, set_has_maximal_iff_noetherian
needs: 047.is-finitely-generated
test: ℤ[x,y] is Noetherian; not: k[x_1,x_2,…] is.
from: cat:noetherian_rings:NoetherianRings m:rings:is_noetherian m:rings:NoetherianRing op:noetherian_rings:NoetherianRings.ParentMethods.is_noetherian op:rings:Rings.ParentMethods.is_noetherian

### noetherian-rings.to-commutative-rings
kind: functor
statement: The full inclusion. It has no left adjoint: a full subcategory with a reflection is closed under limits, and the infinite product F2^ℕ is not Noetherian.
as-functor: Full and faithful; creates finite products; not all limits (F2^ℕ is the limit).
why: finite products: in F2^ℕ the ideal of finitely supported sequences is not finitely generated
origin: native
compute: nothing to compute
engines: none
formal: new
needs: noetherian-rings.is-noetherian 022.limit
test: ℤ×ℤ[x] is Noetherian; not: F2^ℕ is.
from: op:noetherian_rings:NoetherianRings.super_categories ; survey 4.2

### noetherian-rings.hilbert-basis
kind: theorem
statement: R Noetherian ⇒ R[x] and R[[x]] Noetherian; hence R[S]/I is for finite S. Localisations M^{-1}R and I-adic completions of Noetherian rings are Noetherian.
as-functor: Closure of the subcategory under R↦R[S], S finite, under quotients, localisation and completion.
why: S finite. Algebras of finite type: ℚ is Noetherian and not of finite type over ℤ, so the converse fails
origin: native
compute: generators of an ideal of R[x] from leading-coefficient ideals; over fields Gröbner bases
engines: none
formal: mathlib Polynomial.isNoetherianRing, MvPolynomial.isNoetherianRing, PowerSeries.instIsNoetherianRing, MvPowerSeries.isNoetherianRing, IsLocalization.isNoetherianRing ; new (adic completions are Noetherian)
needs: noetherian-rings.is-noetherian 022.polynomial-ring 022.localization
test: ℤ[x,y]/(xy) is Noetherian; not: a subring of ℤ[x,y] is Noetherian.
from: cat:noetherian_rings:NoetherianRings ; Mathlib RingTheory/Polynomial/Basic

### noetherian-rings.modules-over
kind: theorem
statement: Finitely generated modules over R Noetherian are Noetherian: submodules are finitely generated, and they are finitely presented. They form an abelian category.
as-functor: Full abelian subcategory of 025 closed under kernels, cokernels, extensions.
why: Noetherian: over k[x,y_1,…]/(xy_i), ker(R→R,1↦x) is not finitely generated
origin: native
compute: kernels by syzygies
engines: Macaulay2: kernel (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/MPolyMap/AffineAlgebras.jl)
formal: mathlib isNoetherian_of_isNoetherianRing_of_finite, Module.finitePresentation_of_finite, FGModuleCat.instAbelian
needs: noetherian-rings.is-noetherian 025.kernel 058.finitely-generated
test: Submodules of ℤ^n are finitely generated; not: submodules of finitely generated modules are finitely generated over every ring.
from: Mathlib RingTheory/Noetherian/Basic

### noetherian-rings.minimal-primes-finite
kind: theorem
statement: R Noetherian has finitely many minimal primes, Spec R is a Noetherian space with finitely many irreducible components; Ass(M) is finite for M finitely generated; the nilradical is nilpotent; every ideal contains a product of primes over it.
as-functor: Finiteness statement on Min(R) of 047.minimal-primes.
why: F2^ℕ has infinitely many minimal primes; k[x_1,…]/(x_i^i) has a nilradical that is not nilpotent
origin: native
compute: by primary decomposition for affine algebras
engines: Macaulay2: minimalPrimes (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: minimal_primes (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Singular: minAssGTZ (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.finite_minimalPrimes_of_isNoetherianRing, PrimeSpectrum.instNoetherianSpace, TopologicalSpace.NoetherianSpace.finite_irreducibleComponents, associatedPrimes.finite, IsNoetherianRing.isNilpotent_nilradical, PrimeSpectrum.exists_primeSpectrum_prod_le
needs: noetherian-rings.is-noetherian 047.minimal-primes 047.associated-primes
test: k[x,y]/(xy) has 2 minimal primes; not: Spec R is finite for Noetherian R.
from: Mathlib RingTheory/Ideal/MinimalPrime/Noetherian

### noetherian-rings.krull-height
kind: theorem
statement: In a Noetherian ring a minimal prime over (a_1..a_n) has height ≤n; so every prime has finite height, and dim R[x]=dim R+1. Conversely a prime of height n is minimal over some ideal with n generators.
as-functor: Bounds 047.height by numbers of generators.
why: Noetherian: in a valuation ring of rank 2 the maximal ideal can be minimal over a principal ideal
origin: native
compute: dimension from a Gröbner basis
engines: Macaulay2: codim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: codim (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Singular: dim (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.height_le_spanRank_toENat, Ideal.height_le_iff_exists_minimalPrimes, Polynomial.ringKrullDim_of_isNoetherianRing
needs: noetherian-rings.is-noetherian 047.height 022.krull-dimension
test: (x,y)⊂k[x,y] has height 2; not: every ideal of height 1 is principal in a Noetherian ring.
from: Mathlib RingTheory/Ideal/KrullsHeightTheorem

### noetherian-rings.krull-intersection
kind: theorem
statement: For I⊆R Noetherian and M finitely generated, N=∩I^nM satisfies IN=N; so ∩I^n=0 if R is a domain with I≠R or if I lies in the Jacobson radical. Artin–Rees: I^nM∩N'=I^{n−c}(I^cM∩N') for n≥c.
as-functor: Injectivity of R→R̂ in 022.completion under these hypotheses; completion is exact on finitely generated modules.
why: Noetherian: germs of C^∞ functions at 0 have ∩m^n≠0; domain: (3)⊂ℤ/6 idempotent
origin: native
compute: c from a Gröbner basis of the Rees algebra
engines: none
formal: mathlib Ideal.mem_iInf_smul_pow_eq_bot_iff, Ideal.iInf_pow_eq_bot_of_isDomain, Ideal.iInf_pow_smul_eq_bot_of_le_jacobson, Ideal.exists_pow_inf_eq_pow_smul
needs: noetherian-rings.is-noetherian 022.completion 047.powers
test: ∩(x,y)^n=0 in k[x,y]; not: ∩m^n=0 for smooth germs.
from: Mathlib RingTheory/Filtration

### noetherian-rings.is-artinian
kind: decision
statement: R Noetherian of dimension 0 (or 0) iff descending chains of ideals stop; then R is the product of finitely many local Artinian rings R_m.
as-functor: Artinian rings are closed under quotients and finite products.
why: Noetherian and dimension 0: ℤ has the chain (2^n); F2^ℕ has dimension 0
origin: native
compute: dim_k R<∞ for affine algebras; idempotents by primary decomposition
engines: Macaulay2: dim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: vdim (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib IsArtinianRing, isArtinianRing_iff_isNoetherianRing_krullDimLE_zero, IsArtinianRing.quotNilradicalPowEquivPi
needs: noetherian-rings.is-noetherian 022.krull-dimension 020.product-decomposition
test: ℤ/12≅ℤ/4×ℤ/3 is Artinian; not: ℤ is.
from: Mathlib RingTheory/Artinian/Ring
