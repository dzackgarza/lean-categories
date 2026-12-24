# 022-commutative-rings: Commutative rings
objects: rings with xy=yx for all x,y (with 1; the zero ring included)
morphisms: all ring morphisms between them (full subcategory of 020)
kind: both-none
paired-with: none
equality: elements: decidable for finitely presented rings (over ℤ or a computable field, by Gröbner bases); not decidable for real numbers or power series given by approximations. Morphisms: on generators. Ideals and subrings: mutual containment. Isomorphism: decidable for finite rings; no general algorithm is known or claimed for finitely presented rings, and isomorphism is never reported as equality.
forgets-to: 022.to-rings 022.multiplicative-commutative-monoid 022.spectrum
parallel-routes: to monoids through 020 or through 021 commutative monoids: cell 022.monoid-square (identity components). To sets: cell 020.carrier-agreement. To magmas by addition or multiplication: two functors 020.additive-group 020.multiplicative-monoid.

### 022.to-rings
kind: functor
statement: The inclusion R↦R.
as-functor: Fully faithful; right adjoint of 020.abelianization, so it creates limits; it creates filtered colimits too, and does not preserve coproducts.
why: coproducts: ℤ[x]⊗ℤ[y]=ℤ[x,y] against ℤ⟨x,y⟩
origin: native
compute: identity on data; membership test is 020.is-commutative
engines: none
formal: mathlib CommRingCat.hasForgetToRingCat
needs: 020.hom 020.abelianization 020.is-commutative
test: Hom(ℤ[x],ℤ)=ℤ in both categories; not: M_2(ℤ) is in the image.
from: api:022-A01 leaf:022-r01 api:022-A02 leaf:022-r02 api:022-A08 leaf:022-r08 cat:commutative_rings:CommutativeRings m:rings:CommutativeRing

### 022.multiplicative-commutative-monoid
kind: functor
statement: R↦(R,·,1) as a commutative monoid.
as-functor: Faithful functor to 021, right adjoint to M↦ℤ[M].
why: none
origin: derived 022.to-rings 020.multiplicative-monoid
compute: computable whenever R is
engines: none
formal: mathlib CommRing.toCommMonoid
needs: 022.to-rings 020.multiplicative-monoid
test: ℤ[ℕ]=ℤ[x] and Hom(ℤ[x],R)=Hom(ℕ,(R,·)); not: it equals the additive monoid functor.
from: api:022-A01 leaf:022-r01 api:022-A08 leaf:022-r08

### 022.monoid-square
kind: cell
statement: The two composites CommutativeRings→Monoids, through 020 and through 021, are joined by the natural isomorphism with identity components.
as-functor: Invertible 2-cell; the lift through the full subcategory 021 is unique.
why: none
origin: derived 022.multiplicative-commutative-monoid 020.multiplicative-monoid
compute: identity
engines: none
formal: new (reflexivity)
needs: 022.multiplicative-commutative-monoid 020.multiplicative-monoid
test: The units of ℤ/9 computed on either route are {1,2,4,5,7,8}; not: the cell also joins the additive route.
from: api:022-A08 leaf:022-r08

### 022.residue-ring
kind: constructor
statement: For n∈ℕ, ℤ/n=ℤ/nℤ with π:ℤ→ℤ/n; ℤ/0=ℤ, ℤ/1=0. Hom(ℤ/n,R) is a point if n·1_R=0 and empty otherwise. ℤ/n→ℤ/m exists iff m|n and is unique.
as-functor: Contravariant functor from (ℕ,|) to commutative rings; fully faithful onto rings that are quotients of ℤ.
why: none
origin: derived 022.quotient 020.integers
compute: representatives 0..n−1 for n>0
engines: Sage: IntegerModRing_generic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/integer_mod_ring.py) ; AbstractAlgebra: residue_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Residue.jl) ; PARI: Mod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: ZmodnZ (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib ZMod ; ZMod.castHom ; ZMod.lift
needs: 022.quotient 020.integers 020.kernel
test: ℤ/12→ℤ/4 sends 7 to 3; not: a morphism ℤ/4→ℤ/12 exists.
from: api:020-A01 leaf:020-r01 api:020-A06 leaf:020-r06 api:022-A01 leaf:022-r01 cap:finite-rings.modular-integer-rings

### 022.limit
kind: universal
statement: Limits of commutative rings are the limits in 020: componentwise operations on the limit of sets, with projections and unique mediators; includes products, equalizers, pullbacks and inverse limits.
as-functor: Limit functor; the inclusion creates it.
why: none
origin: derived 022.to-rings 020.limit
compute: finite products componentwise; the pullback of surjections of affine algebras is finitely generated
engines: Hecke: direct_product (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/StructureConstantAlgebra.jl) ; Macaulay2: directSum (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib CommRingCat.hasLimits ; Pi.commRing
needs: 022.to-rings 020.limit
test: ℤ/2×ℤ/3 has the unit (1,1) of additive order 6; not: a product of two fields is a field.
from: api:020-A08 leaf:020-r08 cat:commutative_rings:CommutativeRings.CartesianProducts ; survey 4.6

### 022.quotient
kind: universal
statement: For an ideal I, R/I with projection π, ker π=I; g:R→S with g(I)=0 factors uniquely. φ:(R,I)→(S,J) with φ(I)⊆J induces R/I→S/J; for I⊆J, (R/I)/(J/I)=R/J.
as-functor: Functor from pairs (R,I) to commutative rings, left adjoint of R↦(R,0); it is 020.quotient at commutative R, where every ideal is two-sided.
why: none
origin: derived 022.to-rings 020.quotient 047.ideal
compute: decidable equality given membership in I: Gröbner bases over computable fields and ℤ; normal forms by groebner-ideals.normal-form
engines: Sage: quotient (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py), QuotientRing_generic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/quotient_ring.py) ; AbstractAlgebra: quo (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/QuotientModule.jl) ; Oscar: quo (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/group_characters.jl) ; Singular: qring (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: QuotientRing (https://github.com/sympy/sympy/blob/master/sympy/polys/domains/quotientring.py)
formal: mathlib Ideal.Quotient.commRing ; Ideal.Quotient.lift ; Ideal.quotientMap
needs: 020.quotient 047.ideal 022.to-rings
test: In ℚ[x,y]/(x²−y), x⁴=y²; not: in ℤ[t]/(2,t²) one has 2≠0.
from: api:022-A03 leaf:022-r03 api:022-A10 leaf:022-r10 api:047-A09 leaf:047-r09 api:020-A06 leaf:020-r06 cap:rings.quotient-ring m:rings:quotient m:rings:QuotientRing_generic m:rings:QuotientRing m:rings:defining_ideal m:rings:cover m:rings:cover_ring m:rings:QuotientRingIdeal_generic m:rings:QuotientRingIdeal_principal cap:rings.ideals-quotients-localization

### 022.image-kernel-comparison
kind: comparison
statement: For φ:R→S, R/ker φ≅im φ with ker φ an ideal of R and im φ a subring of S.
as-functor: Natural isomorphism on the arrow category.
why: none
origin: derived 022.to-rings 020.first-isomorphism
compute: kernel of a map of affine algebras by elimination
engines: Macaulay2: kernel, coimage (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/ProjectiveSchemes/Morphisms/Types.jl)
formal: mathlib RingHom.quotientKerEquivRange
needs: 022.to-rings 020.first-isomorphism 022.quotient
test: ker(ℚ[x,y]→ℚ[t], x↦t², y↦t³)=(x³−y²); not: this kernel is zero.
from: api:022-A03 leaf:022-r03

### 022.polynomial-ring
kind: universal
statement: For a set S (finite or infinite), R[S]=R[x_s : s∈S] with constants C:R→R[S] and variables S→U(R[S]); for φ:R→T and b:S→U(T) there is a unique morphism R[S]→T extending φ and sending x_s to b_s. Additively it is the free R-module on finitely supported functions S→ℕ.
as-functor: Functor (R,S)↦R[S] from CommRings×Set, left adjoint to T↦(T,U(T)); R[S⊔S']≅R[S][S']; R[−] sends S to the filtered union over finite subsets.
why: none
origin: derived 021.free-commutative-monoid 020.monoid-ring
compute: for computable R and S with decidable equality; only finitely many variables occur in each element
engines: Sage: PolynomialRing_generic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_ring.py), MPolynomialRing_base (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx), InfinitePolynomialRing_sparse (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/infinite_polynomial_ring.py) ; AbstractAlgebra: polynomial_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MPoly.jl), universal_polynomial_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/UnivPoly.jl) ; GAP: PolynomialRing (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: PolynomialRing (https://github.com/sympy/sympy/blob/master/sympy/polys/domains/old_polynomialring.py) ; PARI: Pol (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib MvPolynomial ; MvPolynomial.eval₂Hom ; Polynomial
needs: 020.monoid-ring 021.free-commutative-monoid 022.to-rings
test: In ℤ[x,y], (x+y)²=x²+2xy+y², and (φ,b)=(id,(2,3)) sends xy to 6; not: ℤ[x_1,x_2,…] is Noetherian.
from: api:001-A40 leaf:001-r40 api:001-A61 leaf:001-r61 api:020-A09 leaf:020-r09 api:020-A13 leaf:020-r13 api:022-A05 leaf:022-r05 api:022-A12 leaf:022-r12 cap:polynomials.univariate-arithmetic cap:polynomials.multivariate-arithmetic cap:polynomial-rings.commutative-and-quotient m:rings:PolynomialRing_commutative m:rings:PolynomialRing_generic m:rings:MPolynomialRing_base m:rings:polygen m:rings:polygens m:rings:extend_variables m:rings:PolynomialBaseringInjection m:rings:is_zero m:rings:is_one

### 022.evaluation
kind: map
statement: For φ:R→T and b:S→U(T), ev_{φ,b}:R[S]→T; special cases evaluation at a point of R^S, substitution of polynomials, extension of coefficients R[S]→T[S], renaming along S→S'.
as-functor: The hom bijection of the adjunction; natural in T, and contravariant in the pair (R,S).
why: none
origin: derived 022.polynomial-ring
compute: Horner scheme; sparse evaluation
engines: Sage: subs (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; AbstractAlgebra: evaluate (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Factor.jl), map_coefficients (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl) ; GAP: Value (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: substitute (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; PARI: subst (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Singular: subst (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib MvPolynomial.eval ; Polynomial.eval₂RingHom ; Polynomial.mapRingHom
needs: 022.polynomial-ring
test: x²+1 at 2 in ℤ/5 is 0; not: p∈F2[x] is determined by its values on F2 (x²+x vanishes on F2).
from: api:001-A41 leaf:001-r41 api:020-A12 leaf:020-r12 api:022-A05 leaf:022-r05 m:rings:subs m:rings:specialization m:rings:map_coefficients m:rings:change_ring m:rings:base_extend m:rings:args

### 022.adjoin-root
kind: constructor
statement: For f∈R[x], R[x]/(f) with R→R[x]/(f) and the root x̄. Morphisms over φ:R→T correspond to roots of φ(f) in T. If f is monic of degree d it is a free R-module with basis 1,…,x̄^{d−1}.
as-functor: Functor from pairs (R,f) with morphisms φ:R→R' and f'|φ(f).
why: monic: ℤ[x]/(2x) is not free over ℤ; ℤ[x]/(2x−1)=ℤ[1/2] is not finitely generated
origin: derived 022.polynomial-ring 022.quotient
compute: remainder by a monic f over any computable R; over a field after making f monic
engines: Sage: PolynomialQuotientRing_generic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_quotient_ring.py), extension (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/commutative_rings.py) ; Nemo: number_field (https://github.com/Nemocas/Nemo.jl/blob/master/src/antic/nf_elem.jl) ; AbstractAlgebra: residue_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Residue.jl) ; PARI: Mod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: AlgebraicExtension (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib AdjoinRoot ; AdjoinRoot.lift ; AdjoinRoot.powerBasis'
needs: 022.polynomial-ring 022.quotient 022.evaluation
test: In ℚ[x]/(x²−2), x̄²=2 and (1+x̄)^{-1}=x̄−1; not: ℤ[x]/(x²−1) is a domain.
from: api:001-A53 leaf:001-r53 api:022-A06 leaf:022-r06 api:022-A07 leaf:022-r07 api:022-A10 leaf:022-r10 cap:rings.extension-by-polynomial m:rings:PolynomialQuotientRing_generic m:rings:PolynomialQuotientRingFactory m:rings:quotient_by_principal_ideal m:rings:extension op:commutative_rings:CommutativeRings.ParentMethods.extension m:rings:polynomial_ring m:rings:modulus

### 022.adjoin-root-translation
kind: comparison
statement: For c∈R the automorphism x↦x+c of R[x] induces R[x]/(f(x))≅R[x]/(f(x+c)), x̄↦x̄+c, with inverse x̄↦x̄−c. More generally any R-automorphism α of R[x] induces R[x]/(f)≅R[x]/(αf).
as-functor: Natural isomorphism; the automorphisms x↦ux+c, u unit, form a group acting on pairs.
why: none
origin: derived 022.adjoin-root 022.evaluation
compute: Taylor shift
engines: none
formal: mathlib Polynomial.taylorEquiv (the automorphism x↦x+c) ; new for the induced isomorphism of the quotients
needs: 022.adjoin-root 022.evaluation
test: F3[x]/(x²+1)≅F3[y]/(y²+2y+2) by x̄↦ȳ+1; not: x̄↦ȳ defines this isomorphism.
from: api:022-A06 leaf:022-r06 api:022-A07 leaf:022-r07 api:023-A04 leaf:023-r04 api:023-A05 leaf:023-r05

### 022.hom-from-presentation
kind: decision
statement: For A=R[S]/(P), φ:R→T and b:S→T: φ and b induce A→T iff φ(p)(b)=0 for all p∈P. Hence Hom_R(A,T) is the set of common zeros of P in T^S.
as-functor: Functor T↦Z_P(T), represented by A; natural bijection with common zeros.
why: finite P for deciding; for infinite P the statement is unchanged
origin: derived 022.polynomial-ring 022.quotient
compute: substitution and zero tests in T
engines: Sage: RingHomomorphism_im_gens (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/SimplifiedAffineScheme/Methods.jl) ; Macaulay2: isWellDefined (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib MvPolynomial.aeval ; Ideal.Quotient.liftₐ
needs: 022.polynomial-ring 022.quotient 022.evaluation
test: ℚ[x,y]/(xy)→ℚ[s], x↦s,y↦0 exists; not: x↦s,y↦t defines ℚ[x,y]/(xy)→ℚ[s,t].
from: api:022-A10 leaf:022-r10 ; survey 4.1

### 022.coproduct
kind: universal
statement: The coproduct of A and B is A⊗_ℤ B with a↦a⊗1, b↦1⊗b; the pushout of A←R→B is A⊗_R B with (a⊗b)(a'⊗b')=aa'⊗bb', and f:A→T, g:B→T agreeing on R give the unique a⊗b↦f(a)g(b). For A=R[S]/P, B=R[S']/P' it is R[S⊔S']/(P,P').
as-functor: Pushout functor on spans; base change B⊗_R− is left adjoint of restriction from B-algebras to R-algebras.
why: none
origin: derived 025.tensor
compute: presentations concatenate without Gröbner bases; equality in the result needs them
engines: Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/group_characters.jl) ; Macaulay2: tensor (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib CommRingCat.pushoutCoconeIsColimit ; Algebra.TensorProduct.lift
needs: 025.tensor 022.polynomial-ring 022.quotient
test: ℤ/4⊗ℤ/6≅ℤ/2; ℂ⊗_ℝℂ≅ℂ×ℂ; not: ℚ(√2)⊗ℚ(√2) is a field.
from: survey 4.7

### 022.coequalizer
kind: universal
statement: The coequalizer of f,g:A→B is B/(f(a)−g(a) : a∈A); if a_1,… generate A as an algebra over a ring on which f=g, the f(a_i)−g(a_i) generate this ideal.
as-functor: Coequalizer functor on parallel pairs.
why: none
origin: derived 022.quotient 047.generated-by
compute: from generators of A
engines: none
formal: new (Ideal.Quotient.lift; colimits exist by CommRingCat.Colimits.colimitIsColimit)
needs: 022.quotient 047.generated-by
test: The coequalizer of x↦0 and x↦5 from ℤ[x] to ℤ is ℤ/5; not: it is ℤ.
from: survey 4.7

### 022.colimit
kind: universal
statement: All small colimits exist: possibly infinite coproducts are filtered unions of finite tensor products, and a colimit is a quotient of a coproduct. Filtered colimits are created on sets.
as-functor: Colimit functor, left adjoint to the constant diagram; it is 020.colimit followed by 020.abelianization.
why: filtered: general colimits are not those of sets; the coproduct ℤ[x]⊗ℤ[y]=ℤ[x,y] is not a disjoint union
origin: derived 022.coproduct 022.coequalizer 020.filtered-colimit
compute: finite diagrams of finitely presented rings have finitely presented colimits
engines: none
formal: mathlib CommRingCat.Colimits.colimitIsColimit
needs: 022.coproduct 022.coequalizer 020.filtered-colimit
test: The coproduct over an infinite set S of ℤ[x_s] is ℤ[S]; not: a coproduct of nonzero rings is nonzero (ℤ/2⊗ℤ/3=0).
from: Mathlib Algebra/Category/Ring/Colimits

### 022.divides
kind: decision
statement: a|b iff ∃c b=ac iff (b)⊆(a). It is a preorder; a,b are associated when a=ub with u a unit, which implies a|b and b|a; the converse holds in integral domains.
as-functor: Functor from commutative rings to preorders (every morphism preserves divisibility).
why: converse needs cancellation: in ℝ-valued continuous functions on [0,3] there are a,b dividing each other without unit factor
origin: native
compute: membership b∈(a); exact quotient in computable domains; undecidable for general computable rings
engines: Sage: divides (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; AbstractAlgebra: divides (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl), divexact (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl) ; Macaulay2: isMember (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; PARI: divrem (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Associated ; associated_of_dvd_dvd
needs: 047.ideal 020.units
test: In ℤ, 3|12 and 5∤12; not: x|1 in ℚ[x].
from: op:fields:Fields.ParentMethods.divides m:rings:divides cap:euclidean.division

### 022.prime-element
kind: decision
statement: p is prime if p≠0, p is no unit, and p|ab⇒p|a or p|b; equivalently p≠0 and (p) is a prime ideal. p is irreducible if it is no unit and p=ab⇒a or b is a unit. In a domain prime implies irreducible.
as-functor: Predicates invariant under associates and isomorphism; not preserved by morphisms.
why: domain for the implication: in ℤ/6, 2 is prime and 2=2·4 with 2,4 non-units
origin: native
compute: ℤ: primality tests; polynomial rings over computable fields with factorisation; quadratic orders by norms
engines: AbstractAlgebra: is_irreducible (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; Nemo: is_prime (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; Sage: is_irreducible (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; GAP: IsPrime, IsIrreducibleRingElement (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: isPrime (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Prime ; Irreducible ; Prime.irreducible
needs: 022.divides 047.is-prime
test: −7 is prime in ℤ, 5=(2+i)(2−i) is not prime in ℤ[i]; not: 2 is prime in ℤ[√−5] (2 | (1+√−5)(1−√−5)).
from: api:022-A04 leaf:022-r04 cap:integers.primality-proving m:rings:is_irreducible

### 022.square-root
kind: decision
statement: Whether a=b² (more generally a=b^n) for some b∈R, and the set of all such b, when nonempty a torsor under n-torsion units if a is a unit. When none exists the root is adjoined by R[x]/(x^n−a).
as-functor: The n-th power is a natural map U⇒U; its fibres are not functorially inhabited.
why: no natural choice of roots exists: on ℂ a multiplicative choice would give √(−1)√(−1)=√1, that is −1=1
origin: native
compute: finite rings; ℤ, ℚ, number fields, finite fields; polynomial rings by factorisation or Newton iteration
engines: Sage: is_square, sqrt (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/commutative_rings.py), nth_root (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: is_square_with_sqrt (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/ext/TestExt/Rings-conformance-tests.jl), is_power (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/julia/Integer.jl) ; PARI: issquare, ispower (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IsSquare
needs: 022.adjoin-root 020.units
test: 4 has in ℤ/15 the roots 2,7,8,13; not: 3 is a square in ℤ/15.
from: op:commutative_rings:CommutativeRings.ElementMethods.is_square op:finite_fields:FiniteFields.ElementMethods.is_square op:commutative_rings:CommutativeRings.ElementMethods.sqrt op:finite_fields:FiniteFields.ElementMethods.sqrt m:rings:is_square m:rings:nth_root

### 022.roots-of-unity
kind: functor
statement: For n≥1, μ_n(R)={z:z^n=1}, a group; z is a primitive n-th root of unity if z has order exactly n. In a domain z^n=1 has at most n solutions, and a primitive n-th root is then a root of the cyclotomic polynomial Φ_n when n is not divisible by the characteristic.
as-functor: μ_n:CommRings→Abelian groups, represented by ℤ[x]/(x^n−1).
why: domain: ℤ/8 has 4 solutions of z²=1
origin: native
compute: finite rings, finite fields, number fields
engines: Sage: zeta (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py), zeta_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: torsion_units (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/TorsionUnits.jl) ; PARI: nfrootsof1, polrootsmod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib rootsOfUnity ; IsPrimitiveRoot
needs: 020.units 022.hom-from-presentation
test: μ_4(ℚ(i)) is cyclic of order 4; not: ℤ contains a primitive 3rd root of unity.
from: op:finite_fields:FiniteFields.ParentMethods.zeta op:rings:Rings.ParentMethods.zeta op:finite_fields:FiniteFields.ParentMethods.zeta_order op:rings:Rings.ParentMethods.zeta_order m:rings:zeta

### 022.localization
kind: universal
statement: For a multiplicative subset M⊆R (1∈M, closed under products), M^{-1}R with ι:R→M^{-1}R, universal among φ:R→T with φ(M)⊆T^×: φ=φ'∘ι, φ'(r/m)=φ(r)φ(m)^{-1}. r/m=r'/m' iff ∃n∈M n(rm'−r'm)=0; ker ι={r: ∃m mr=0}. It is 0 iff 0∈M.
as-functor: Functor from pairs (R,M) with φ(M)⊆M'; left adjoint of T↦(T,T^×). ι is a flat epimorphism.
why: the factor n: in ℤ/6 with M={1,2,4}, 3·2=0 so 3/1=0
origin: native
compute: for M generated by f_1..f_k and R=R_0[S]/P: R_0[S,t]/(P, t·f_1⋯f_k−1); complements of primes by elimination; equality decidable for affine algebras
engines: Oscar: localization (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/localization_interface.jl) ; Sage: Localization (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/localization.py), localization (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/integral_domains.py) ; Macaulay2: localize (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib IsLocalization ; IsLocalization.lift ; Localization.mk
needs: 020.units 022.quotient 022.polynomial-ring
test: ℤ[1/6]→ℤ/5 exists with 1/6↦1; not: ℤ[1/2]→ℤ/4 exists.
from: api:022-A03 leaf:022-r03 api:022-A14 leaf:022-r14 api:022-A15 leaf:022-r15 op:integral_domains:IntegralDomains.ParentMethods.localization op:rings:Rings.ParentMethods.localization m:rings:Localization

### 022.principal-localization
kind: constructor
statement: R_f=R[t]/(tf−1) inverts one element f; R_f=0 iff f is nilpotent; R_{fg}=(R_f)_g. For f_1,…,f_n generating the unit ideal, R is the equalizer of ΠR_{f_i}⇉ΠR_{f_if_j}.
as-functor: Functor on the preorder of R with f≤g iff f|g^n for some n≥1.
why: generating 1: the equalizer statement fails if they do not generate 1 (ℤ→ℤ[1/2])
origin: derived 022.localization 022.adjoin-root
compute: presentation immediate
engines: Oscar: powers_of_element (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-localizations.jl), localization (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/localization_interface.jl) ; Macaulay2: localize (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Localization.Away, IsLocalization.Away.lift ; new for the equalizer of a covering family
needs: 022.localization 022.adjoin-root 022.limit
test: ℚ[x,y]/(xy) localized at x is ℚ[x,1/x]; not: R→R_f is injective for every f.
from: api:022-A15 leaf:022-r15

### 022.localization-at-prime
kind: constructor
statement: For a prime p, R_p=(R∖p)^{-1}R, a local ring with maximal ideal pR_p and residue field R_p/pR_p=Frac(R/p). For φ:R→T and q prime of T with p=φ^{-1}(q) there is a unique local morphism R_p→T_q over φ.
as-functor: Functor from pairs (R,p) with φ^{-1}(q)=p to local-rings.
why: none
origin: derived 022.localization
compute: affine algebras over a computable field: arithmetic of fractions, equality by annihilator tests; standard bases for local orders at rational points
engines: Oscar: complement_of_prime_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-localizations.jl), localization (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/localization_interface.jl)
formal: mathlib Localization.AtPrime ; IsLocalRing.ResidueField ; Localization.localRingHom
needs: 022.localization 047.is-prime
test: ℤ_(5) contains 1/2 and not 1/5, residue field F5; not: ℤ_(5) has two maximal ideals.
from: api:022-A10 leaf:022-r10 api:022-A15 leaf:022-r15 cap:rings.residue-field

### 022.total-fractions
kind: constructor
statement: Q(R)=M^{-1}R for M the regular elements; R→Q(R) is injective, and Q(R)=Frac(R) for a domain. For reduced Noetherian R, Q(R)=ΠFrac(R/p) over the minimal primes p.
as-functor: Functor for morphisms preserving regular elements (e.g. flat ones), not for all.
why: domain for a field: k[x]/(x²) is its own total ring of fractions; reduced and Noetherian for the finite product of fields
origin: derived 022.localization 020.regular-elements
compute: affine algebras via annihilators and minimal primes
engines: AbstractAlgebra: total_ring_of_fractions (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/TotalFraction.jl) ; Macaulay2: frac (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib FractionRing, IsFractionRing ; new for the product over the minimal primes
needs: 022.localization 020.regular-elements
test: Q(ℤ×ℤ)=ℚ×ℚ; not: Q(ℤ/4) is a field (it is ℤ/4).
from: Mathlib RingTheory/Localization/FractionRing

### 022.spectrum
kind: functor
statement: Spec R=set of prime ideals; φ:R→T gives Spec T→Spec R, q↦φ^{-1}(q). Points of Spec R are equivalence classes of morphisms to fields. Max R⊆Spec R is the subset of maximal ideals.
as-functor: Functor CommRings^op→Set (with the Zariski topology to 082 and to 036 schemes); Max is not functorial for all morphisms, it is for finite type algebras over a field.
why: Max: ℤ→ℚ pulls (0) back to (0), not maximal
origin: native
compute: finite rings: complete list; ℤ and k[x]: primes are listable; affine algebras: finite set iff dimension 0, otherwise represented by prime tests
engines: Macaulay2: Spec, minimalPrimes (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: spec (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Constructors.jl)
formal: mathlib PrimeSpectrum ; PrimeSpectrum.comap ; MaximalSpectrum
needs: 047.is-prime 047.contraction
test: Spec ℤ/12={(2),(3)}; Spec of ℤ→ℤ[i] sends (2+i) to (5); not: Spec 0 has one point.
from: Mathlib RingTheory/Spectrum

### 022.spectrum-of-constructions
kind: theorem
statement: Spec(R/I)={p⊇I}; Spec(M^{-1}R)={p: p∩M=∅}; Spec(R×S)=Spec R⊔Spec S; Spec(A⊗_R B)→Spec A×_{Spec R}Spec B is surjective. Spec R=∅ iff R=0.
as-functor: The first three are natural bijections; Spec sends finite products to coproducts.
why: finite products: Spec of an infinite product of fields contains nonprincipal ultrafilters
origin: native
compute: from the constructions
engines: none
formal: mathlib PrimeSpectrum.primeSpectrumProd ; IsLocalization.orderIsoOfPrime
needs: 022.spectrum 022.quotient 022.localization 022.limit 022.coproduct
test: Spec ℤ[1/6] omits exactly (2) and (3); not: Spec(ℂ⊗_ℝℂ) has one point (it has two).
from: Mathlib RingTheory/Spectrum/Prime

### 022.residue-field
kind: functor
statement: κ(p)=Frac(R/p)=R_p/pR_p for a prime p, with R→κ(p) of kernel p; for q over p an extension κ(p)→κ(q).
as-functor: Functor from pairs (R,p) with p=φ^{-1}(q) to 023 fields; elements of R become functions p↦f(p)∈κ(p).
why: none
origin: derived 022.quotient 023.fraction-field
compute: field arithmetic on R/p when p has a Gröbner basis; ℤ and polynomial rings over finite fields: finite fields
engines: Sage: residue_field (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx), residue_field (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/discrete_valuation.py) ; Hecke: residue_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/ResidueField.jl) ; PARI: nfmodprinit (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Macaulay2: frac (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Ideal.ResidueField
needs: 022.quotient 023.fraction-field 047.is-prime 022.spectrum
test: κ of (x²+1)⊂ℚ[x] is ℚ(i); not: κ((0)) of ℤ is ℤ.
from: api:022-A10 leaf:022-r10 cap:rings.residue-field op:discrete_valuation:DiscreteValuationFields.ParentMethods.residue_field op:discrete_valuation:DiscreteValuationRings.ParentMethods.residue_field m:rings:residue_field

### 022.krull-dimension
kind: map
statement: dim R=sup of lengths n of chains p_0⊊…⊊p_n of primes, in {−∞}∪ℕ∪{∞}; dim 0=−∞. dim R/I≤dim R; dim R[x]≥dim R+1.
as-functor: Monotone for quotients and integral extensions (equality for injective integral extensions); not functorial for all morphisms.
why: equality dim R[x]=dim R+1 needs Noetherian: otherwise values up to 2dim R+1 occur
origin: native
compute: affine algebras over a field: degree of the Hilbert polynomial or independent sets of variables; over ℤ via fibres
engines: Sage: krull_dimension (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/commutative_rings.py), dimension (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: krull_dim (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: dim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: dim (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib ringKrullDim
needs: 022.spectrum
test: dim ℤ[x]=2, dim ℚ[x,y]/(xy)=1; not: dim ℤ/4=1.
from: api:022-A13 leaf:022-r13 op:commutative_rings:CommutativeRings.ParentMethods.krull_dimension op:dedekind_domains:DedekindDomains.ParentMethods.krull_dimension op:fields:Fields.ParentMethods.krull_dimension m:rings:krull_dimension

### 022.is-reduced
kind: decision
statement: R is reduced iff 0 is its only nilpotent; R_red=R/√0 is universal among reduced quotients.
as-functor: R↦R_red is left adjoint to the inclusion of reduced rings; Spec R_red=Spec R.
why: none
origin: derived 047.radical 022.quotient
compute: affine algebras via the radical; ℤ/n by squarefreeness
engines: Oscar: is_reduced (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Properties.jl)
formal: mathlib IsReduced ; nilradical
needs: 047.radical 022.quotient 020.nilpotent-elements
test: (ℤ/12)_red=ℤ/6; not: ℚ[x]/(x²) is reduced.
from: Mathlib RingTheory/Nilpotent

### 022.connected-components
kind: comparison
statement: Idempotents of R form a Boolean algebra B(R) isomorphic to the algebra of clopen subsets of Spec R; R is connected iff R≠0 and B(R)={0,1}. If Spec R is Noetherian, R is a finite product of connected rings, uniquely.
as-functor: B:CommRings→Boolean algebras, representable by ℤ×ℤ; it commutes with filtered colimits.
why: Noetherian for finite decomposition: F2^ℕ has infinitely many clopen sets
origin: derived 020.idempotents 020.product-decomposition
compute: affine algebras by primary decomposition; finite rings
engines: none
formal: mathlib PrimeSpectrum.isIdempotentElemEquivClopens
needs: 020.idempotents 020.product-decomposition 022.spectrum 007.boolean-algebra
test: ℚ[x]/(x²−1) has 4 idempotents; not: ℤ[x]/(x²−1) has 4 (it has 2, since 1/2 is missing).
from: Mathlib RingTheory/Spectrum/Prime

### 022.boolean-rings
kind: comparison
statement: Rings with x²=x for all x are commutative of characteristic dividing 2; x∧y=xy, x∨y=x+y+xy, ¬x=1+x make them Boolean algebras, with inverse x+y=(x∧¬y)∨(y∧¬x), xy=x∧y.
as-functor: Isomorphism of categories Boolean rings≅007 Boolean algebras, identity on underlying sets.
why: none
origin: native
compute: computable whenever R is
engines: Sage: BooleanPolynomialRing_base (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx)
formal: mathlib BooleanRing.toBooleanAlgebra, BooleanAlgebra.toBooleanRing (the inverse construction), boolRingCatEquivBoolAlg (the equivalence of categories), BooleanRing.toCommRing, BooleanRing.add_self
needs: 022.to-rings 007.boolean-algebra
test: F2×F2 corresponds to the power set of 2 points; not: F4 is a Boolean ring.
from: m:rings:BooleanPolynomialRing_base ; Mathlib Algebra/Ring/BooleanRing

### 022.function-ring
kind: functor
statement: For a set X, R^X with pointwise operations; x∈X gives evaluation R^X→R. Restriction along X'→X is a ring morphism R^X→R^{X'}. Zero sets, supports and products of functions are pointwise.
as-functor: Functor CommRings×Set^op→CommRings, X↦R^X sends coproducts to products.
why: none
origin: derived 022.limit
compute: finite X; for infinite X pointwise evaluation only, equality undecidable
engines: none
formal: mathlib Pi.commRing ; Pi.evalRingHom
needs: 022.limit
test: (ℤ/2)^{1,2,3} has 8 elements; not: ℤ^ℕ is countable.
from: Mathlib Algebra/Ring/Pi

### 022.integral-element
kind: decision
statement: For φ:R→T, t∈T is integral if t is a root of a monic polynomial over R; iff R[t] is a finitely generated R-module. Integral elements form a subring.
as-functor: Compatible with base change and localization.
why: monic: every rational a/b is a root of bx−a
origin: native
compute: T a computable domain over a normal computable R: coefficients of the minimal polynomial lie in R; affine algebras by elimination
engines: Hecke: is_integral (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl) ; Sage: is_integral (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_element.pyx) ; Macaulay2: isFinite (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib IsIntegral ; integralClosure ; IsIntegral.add
needs: 022.adjoin-root 022.evaluation
test: (1+√5)/2 is integral over ℤ; not: (1+√3)/2 is (it satisfies x²−x−1/2=0).
from: Mathlib RingTheory/IntegralClosure

### 022.integral-closure-in
kind: universal
statement: For φ:R→T the integral closure R̃_T={t integral over R}, the largest integral R-subalgebra of T. The closure is idempotent and commutes with localization of R.
as-functor: Functor on arrows; T↦R̃_T is right adjoint to including integral R-algebras in R-algebras.
why: none
origin: native
compute: T finite over Frac(R), R a finitely generated domain over ℤ or a field with finite normalisation; Round 2/4 algorithms for orders, de Jong's algorithm for affine rings
engines: Hecke: maximal_order (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Order.jl), integral_closure (https://github.com/thofma/Hecke.jl/blob/master/src/GenOrd/GenOrd.jl) ; Macaulay2: integralClosure (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Sage: maximal_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; PARI: nfbasis (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Singular: normal (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib integralClosure, integralClosure_idem (idempotence), IsLocalization.integralClosure (localization)
needs: 022.integral-element
test: The integral closure of ℤ in ℚ(√5) is ℤ[(1+√5)/2]; not: it is ℤ[√5].
from: op:dedekind_domains:DedekindDomains.ParentMethods.integral_closure op:fields:Fields.ParentMethods.integral_closure ; Mathlib RingTheory/IntegralClosure

### 022.integral-morphisms
kind: theorem
statement: For integral φ:R→T injective: Spec T→Spec R is surjective, there are no inclusions between primes over the same prime, chains lift (going up), dim R=dim T, and a prime q is maximal iff φ^{-1}(q) is. For domains with R normal chains descend (going down). T integral and of finite type iff T is a finite R-module.
as-functor: Integral morphisms are closed under composition and base change.
why: normality: going down can fail when R is not integrally closed; integrality: Spec ℚ→Spec ℤ is not surjective
origin: native
compute: finiteness test by leading monomials in a Gröbner basis
engines: Macaulay2: isFinite (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: is_finite (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/GAPGroups.jl)
formal: mathlib Algebra.IsIntegral ; Ideal.exists_ideal_over_prime_of_isIntegral
needs: 022.integral-element 022.spectrum 022.krull-dimension
test: ℤ→ℤ[i] is integral and (3) stays prime; not: ℤ→ℤ[1/2] is integral.
from: Mathlib RingTheory/Ideal/GoingUp

### 022.finiteness-of-morphisms
kind: decision
statement: φ:R→T is of finite type if T≅R[x_1..x_n]/I, of finite presentation if moreover I can be chosen finitely generated, finite if T is a finitely generated module, quasi-finite if of finite type with finite fibres.
as-functor: Classes of morphisms closed under composition and base change.
why: finite n: ℤ→ℚ is not of finite type. Over Noetherian R finite type implies finite presentation, over k[x_1,x_2,…] not
origin: native
compute: given by the presentation; finiteness of a module by Gröbner bases
engines: Macaulay2: isFinite (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: is_finite (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/GAPGroups.jl)
formal: mathlib RingHom.FiniteType ; RingHom.FinitePresentation ; RingHom.Finite
needs: 022.polynomial-ring 022.quotient 022.coproduct
test: ℚ[x]→ℚ[x,y]/(y²−x) is finite; not: ℚ[x]→ℚ[x,y]/(xy−1) is finite.
from: Mathlib RingTheory/FiniteType

### 022.completion
kind: functor
statement: For an ideal I the I-adic completion R̂=lim R/I^n with R→R̂, kernel ∩I^n; coherent sequences (r_n) with r_{n+1}≡r_n mod I^n. For I finitely generated R̂ is IR̂-adically complete and R̂/I^nR̂=R/I^n.
as-functor: Functor from pairs (R,I) with φ(I)⊆J to commutative rings; for finite S, R[S] completed at (S) is the power series ring.
why: I finitely generated: for (x_1,x_2,…) in infinitely many variables the completion need not be complete
origin: derived 022.limit 022.quotient
compute: elements to any finite precision; equality undecidable
engines: Sage: completion (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx) ; Hecke: completion (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/Completions.jl) ; Oscar: completion (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GModule/src/GaloisCohomology.jl) ; Singular: ring (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib AdicCompletion
needs: 022.limit 022.quotient 047.powers
test: ℤ completed at (5) contains √−1; not: ℤ→lim ℤ/2^n is surjective.
from: cap:rings.completion m:rings:completion ; Mathlib RingTheory/AdicCompletion

### 022.frobenius
kind: map
statement: For R of prime characteristic p, F:x↦x^p is a ring endomorphism, F^n:x↦x^{p^n}. R is perfect if F is bijective; lim_F R→R is universal among morphisms from perfect rings, and R→colim_F R among morphisms to perfect rings.
as-functor: Natural endomorphism of the identity functor on commutative rings of characteristic p.
why: characteristic p: on ℤ, (1+1)³≠1+1
origin: native
compute: computable whenever R is; kernel is zero iff R is reduced
engines: Sage: frobenius_endomorphism (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_base.pyx) ; Nemo: frobenius (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fq.jl), absolute_frobenius (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fq_default_extended.jl) ; GAP: FrobeniusAutomorphism (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib frobenius ; PerfectClosure ; Perfection ; PerfectRing
needs: 020.characteristic 022.is-reduced
test: On F2[x], F(1+x)=1+x²; not: F is surjective on F2[x].
from: op:commutative_rings:CommutativeRings.ParentMethods.frobenius_endomorphism m:rings:FrobeniusEndomorphism_generic m:rings:power

### 022.witt-vectors
kind: functor
statement: For a prime p, W(R) has underlying set R^ℕ and the unique functorial ring structure for which the ghost maps w_n(x)=Σ_{i≤n}p^i x_i^{p^{n−i}} are ring morphisms to R; truncations W_n(R)=W(R)/V^nW(R); Teichmüller r↦[r]=(r,0,0,…) is multiplicative; Verschiebung V, Frobenius F with FV=p.
as-functor: Functor CommRings→CommRings, with W_1=id; for perfect R of characteristic p, W(R) is p-torsion free with W(R)/p=R.
why: prime p for the p-typical form; perfect for W(R)/p=R
origin: native
compute: universal polynomials over ℤ; exact on W_n(R) for computable R
engines: Sage: WittVectorRing (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/witt_vector_ring.py)
formal: mathlib WittVector ; WittVector.ghostMap ; WittVector.teichmuller
needs: 022.polynomial-ring 022.limit 022.frobenius
test: W_2(F2)≅ℤ/4 and W(F_p)≅ℤ_p; not: W(F2)≅F2^ℕ as rings.
from: Mathlib RingTheory/WittVector, Sage witt_vector_ring

### 022.derivation-module
kind: functor
statement: For A→R and an R-module M, Der_A(R,M)={d:R→M additive, d(xy)=x dy+y dx, dA=0}, an R-module; for θ:R→R twisted by d(xy)=θ(x)dy+y dx. d is determined by its values on generators, subject to Σ(∂p/∂x_i)dx_i=0 for relations p.
as-functor: Functor of M; Der_A(R,M)≅Hom_R(Ω_{R/A},M) naturally.
why: none
origin: derived 020.derivation
compute: finitely presented R: kernel of the transposed Jacobian matrix over R
engines: Sage: derivation_module, derivation (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/commutative_rings.py) ; Macaulay2: Hom (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Derivation ; Derivation.liftOfSurjective
needs: 020.derivation 022.polynomial-ring
test: Der_ℚ(ℚ[x,y]) is free on ∂/∂x,∂/∂y; not: d/dx descends to ℚ[x]/(x²).
from: op:commutative_rings:CommutativeRings.ParentMethods.derivation op:commutative_rings:CommutativeRings.ParentMethods.derivation_module cap:rings.derivations

### 022.kahler-differentials
kind: universal
statement: Ω_{R/A}=I/I² for I=ker(R⊗_A R→R), d r=1⊗r−r⊗1 mod I², universal A-derivation. For A[S]/P: generated by dx_s with relations dp. For A→R→T: T⊗_RΩ_{R/A}→Ω_{T/A}→Ω_{T/R}→0 exact.
as-functor: Functor from arrows of commutative rings to pairs (ring, module).
why: none
origin: derived 022.coproduct 047.product
compute: Jacobian presentation matrix
engines: Oscar: kaehler_differentials (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/deRhamComplexes.jl) ; Singular: jacob (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib KaehlerDifferential ; KaehlerDifferential.D
needs: 022.derivation-module 022.coproduct 025.cokernel 047.product
test: For R=ℚ[x]/(x²), Ω=R dx/(2x dx) has ℚ-dimension 1; not: Ω_{ℚ(√2)/ℚ}≠0.
from: api:001-A68 leaf:001-r68 Mathlib RingTheory/Kaehler

### 022.picard-group
kind: functor
statement: Pic R=isomorphism classes of invertible modules L (L⊗L'≅R) under ⊗; φ induces L↦T⊗_R L. Pic R=0 for local rings and for unique factorisation domains.
as-functor: Functor CommRings→Abelian groups.
why: none
origin: native
compute: orders in number fields and affine curves over finite fields via class groups; no general algorithm
engines: Hecke: picard_group (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/PicardGroup.jl) ; Sage: class_group (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py)
formal: mathlib CommRing.Pic ; CommRing.Pic.mapRingHom
needs: 025.tensor 025.extension-of-scalars
test: Pic ℤ[√−5]≅ℤ/2; not: Pic ℤ[√−1]≠0.
from: Mathlib RingTheory/PicardGroup

### 022.continuant
kind: map
statement: K()=1, K(a_1)=a_1, K(a_1..a_n)=a_nK(a_1..a_{n−1})+K(a_1..a_{n−2}). It is the (1,1) entry of Π[[a_i,1],[1,0]] and K(a_1..a_n)=K(a_n..a_1).
as-functor: Natural transformation from finite lists in U(R) to U(R).
why: commutativity: reversal symmetry fails otherwise (ab+1 against ba+1)
origin: native
compute: linear recurrence
engines: Sage: continuant (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py)
formal: mathlib GenContFract.contsAux (over a division ring) ; new for the polynomials over a commutative ring and the symmetry
needs: 020.matrix-ring 020.operations
test: K(1,2,3)=10; not: K(1,2,3)=9.
from: cap:continued-fractions.continuant

### 022.cyclotomic-cosets
kind: map
statement: For finite R and q∈R^×, the orbits of x↦qx on R; for R=ℤ/n and q a prime power coprime to n the orbits index the irreducible factors of x^n−1 over F_q, each of degree the orbit size.
as-functor: Orbits functor for the action of ⟨q⟩ on the additive group of R.
why: finite R for finite orbits: 2 acts on ℚ with infinite orbits; q a unit so that the map is a permutation
origin: derived 020.multiplicative-monoid 074.orbits
compute: finite listing
engines: Sage: cyclotomic_cosets (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/commutative_rings.py)
formal: mathlib MulAction.orbitRel.Quotient (the set of orbits, for the powers of q acting on R), Polynomial.natDegree_of_dvd_cyclotomic_of_irreducible, Polynomial.normalizedFactors_cyclotomic_card (degree and number of the irreducible factors of Φ_n over F_q) ; new for the bijection of orbits on ℤ/n with the irreducible factors of x^n−1
needs: 020.units 074.orbits
test: For q=2, n=7 the cosets are {0},{1,2,4},{3,5,6}; not: for n=9, q=2 there are 4 cosets (they are {0},{3,6},{1,2,4,5,7,8}).
from: op:commutative_rings:CommutativeRings.Finite.ParentMethods.cyclotomic_cosets cat:commutative_rings:CommutativeRings.Finite

### 022.finite-ring-structure
kind: theorem
statement: A finite commutative ring is a finite product of finite local rings, uniquely; the residue fields are finite and |R_i| is a power of the residue characteristic. R^×=ΠR_i^×, with R_i^×≅κ_i^××(1+m_i).
as-functor: Decomposition over Spec R, natural for isomorphisms.
why: finite (or Artinian): ℤ is no product of local rings
origin: derived 022.connected-components 022.localization-at-prime
compute: finite search or primary decomposition of 0; unit group by generators
engines: Sage: IntegerModRing_generic, unit_gens (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/integer_mod_ring.py) ; Hecke: unit_group (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/ResidueRingMultGrp.jl) ; GAP: Units (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsArtinianRing.of_finite, IsArtinianRing.quotNilradicalPowEquivPi (product of the local rings R/m^n), MaximalSpectrum.toPiLocalizationEquiv (R≃Π R_m for discrete spectrum), MulEquiv.piUnits (units of a product) ; new for the uniqueness, |R_i| a power of the residue characteristic, and R_i^×≅κ_i^××(1+m_i)
needs: 022.connected-components 022.localization-at-prime 020.units
test: (ℤ/9)^× is cyclic of order 6; not: (ℤ/8)^× is cyclic.
from: cat:commutative_rings:CommutativeRings.Finite.ParentMethods ; Mathlib RingTheory/Artinian

### 022.trace-norm
kind: map
statement: For T a finitely generated projective R-module (via R→T commutative), t∈T acts by multiplication: Tr(t)∈R, N(t)∈R and characteristic polynomial χ_t. Tr is R-linear, N multiplicative, both commute with base change and are transitive in towers of free extensions; disc=det(Tr(b_ib_j)) for a basis, defined up to squares of units.
as-functor: Natural for base change of the pair R→T.
why: finite projective: multiplication by x on R[x] has no determinant
origin: derived 022.to-rings 025.restriction-of-scalars
compute: matrix of multiplication in a basis
engines: Sage: norm, trace (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_element.pyx) ; Hecke: norm, tr (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl) ; AbstractAlgebra: norm (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/FunctionField.jl) ; PARI: norm, trace, charpoly (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Algebra.trace ; Algebra.norm ; Algebra.discr
needs: 025.restriction-of-scalars 054.basis 022.adjoin-root
test: For ℤ[√2]: N(1+√2)=−1, Tr=2, disc of (1,√2)=8; not: N is additive.
from: Mathlib RingTheory/Trace, RingTheory/Norm

### 022.etale-decision
kind: decision
statement: For T=R[x_1..x_n]/(f_1..f_c): T is formally smooth, unramified or étale if R-algebra morphisms T→B/N with N²=0 have at least one, at most one or exactly one lift T→B; unramified iff Ω_{T/R}=0 (finite type), étale iff flat, unramified and finitely presented. R[x]_g/(f) with f' a unit is standard étale.
as-functor: Classes of morphisms closed under composition and base change.
why: finite presentation: infinite separable algebraic extensions are formally étale and not étale
origin: native
compute: Jacobian criterion: ideal of minors by Gröbner bases
engines: Oscar: is_smooth (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/RationalPoint/AffineRationalPoint.jl) ; Macaulay2: singularLocus (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Algebra.Etale ; Algebra.FormallySmooth ; Algebra.Unramified
needs: 022.kahler-differentials 022.finiteness-of-morphisms
test: ℚ→ℚ[x]/(x²−2) is étale; not: ℤ→ℤ[√2] is étale (ramified at 2).
from: Mathlib RingTheory/Etale

### 022.weil-restriction
kind: functor
statement: For R→T with T a finitely generated free R-module (or projective), base change −⊗_R T: R-algebras→T-algebras has the left adjoint Res on algebras: Hom_R(Res A,B)=Hom_T(A,B⊗_R T). For A=T[S]/P choose a basis e_i of T, put x_s=Σy_{s,i}e_i and expand P in the basis: Res A=R[S×I]/P'.
as-functor: Functor T-algebras→R-algebras, independent of the basis up to unique isomorphism.
why: finite free: the expansion needs finitely many coordinates; for T=R[x] base change does not commute with infinite products, so no left adjoint exists
origin: native
compute: substitution and expansion in a basis
engines: Sage: weil_restriction (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py)
formal: new (adjunction from TensorProduct and Module.Free)
needs: 022.coproduct 022.hom-from-presentation 054.basis 056.coordinates
test: Res_{ℂ/ℝ} of ℂ[z]/(z²+1) is ℝ[x,y]/(x²−y²+1, 2xy); not: it is ℝ[x]/(x²+1).
from: m:rings:weil_restriction ; Mathlib RingTheory/WeilRestriction where present
