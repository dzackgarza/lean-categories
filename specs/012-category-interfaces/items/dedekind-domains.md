# dedekind-domains: Dedekind domains
objects: integral domains that are Noetherian, integrally closed and of dimension ≤1 (fields are included; statements on primes concern nonzero primes)
morphisms: all morphisms of commutative rings; for ideal extension the injective ones
kind: existence
paired-with: both-none; prime factorisations and class group generators are chosen where stated
equality: isomorphism of rings
forgets-to: dedekind-domains.to-noetherian-normal
parallel-routes: class group as fractional ideals modulo principal ones and as Pic(R): isomorphism dedekind-domains.class-group. R↦Div(R) and R↦Cl(R): quotient transformation, not invertible.

### dedekind-domains.is-dedekind
kind: decision
statement: For a domain R that is not a field, equivalent: Noetherian, normal, dim 1; every nonzero ideal is a product of primes; every nonzero fractional ideal is invertible; R is Noetherian and R_p is a discrete valuation ring for each p≠0.
as-functor: Closed under localisation, and under integral closure in finite extensions of Frac(R) (Krull–Akizuki); not under subrings or R↦R[x].
why: ℤ[√−3] is not normal; k[x,y] has dimension 2; the ring of algebraic integers is not Noetherian
origin: native
compute: rings of integers and normal affine curves by construction; for affine domains test normality and dimension
engines: Oscar: is_normal (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Methods.jl) ; Macaulay2: isNormal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Sage: is_integrally_closed (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/order.py), is_noetherian (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx)
formal: mathlib IsDedekindDomain ; isDedekindDomain_iff
needs: noetherian-rings.is-noetherian integral-domains.is-integrally-closed 022.krull-dimension
test: ℤ[√−5] is Dedekind and not a PID; not: ℤ[√5] is Dedekind.
from: cat:dedekind_domains:DedekindDomains m:rings:DedekindDomain op:dedekind_domains:DedekindDomains.super_categories op:dedekind_domains:DedekindDomains.ParentMethods.is_integrally_closed op:dedekind_domains:DedekindDomains.ParentMethods.is_noetherian

### dedekind-domains.to-noetherian-normal
kind: functor
statement: Full inclusion into Noetherian rings, integrally closed domains and rings of dimension ≤1; it is their intersection.
as-functor: Intersection of three full subcategories of domains.
why: none
origin: native
compute: nothing to compute
engines: none
formal: mathlib IsDedekindDomain ; IsDedekindRing
needs: dedekind-domains.is-dedekind
test: A normal Noetherian domain k[x,y] is not in the image; not: every Noetherian domain of dimension 1 is.
from: op:dedekind_domains:DedekindDomains.super_categories

### dedekind-domains.fractional-ideal
kind: constructor
statement: Nonzero f.g. R-submodules I⊂K=Frac(R), i.e. dI⊆R for some d≠0. Operations I+J, I∩J, IJ, I^{-1}=(R:_K I); II^{-1}=R. I is an integral ideal iff I⊆R.
as-functor: Functor on injective morphisms: I↦IS. The nonzero fractional ideals form a lattice-ordered abelian group Div(R).
why: invertibility: for R=ℤ[√−3], I=(2,1+√−3): I·I^{-1}≠R
origin: native
compute: Hermite form over ℤ or k[x]; two-element form; denominator d
engines: Sage: Ideal_fractional (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Hecke: fractional_ideal (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/ConstantField.jl), inv (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgMatElem.jl) ; PARI: idealmul, idealinv, idealhnf (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib FractionalIdeal ; FractionalIdeal.semifield
needs: 023.fraction-field 047.product 047.colon integral-domains.fractional-ideal
test: (1/2)ℤ·(6)=(3); (2,1+√−5)^{-1}=½(2,1−√−5); not: every fractional ideal of ℤ[√−3] is invertible.
from: m:rings:Ideal_fractional ; Mathlib RingTheory/FractionalIdeal

### dedekind-domains.ideal-factorisation
kind: comparison
statement: Div(R)≅ℤ^(Max R), I=Πp^{v_p(I)}; integral ideals ↔ℕ^(Max R). I|J iff J⊆I; gcd=I+J, lcm=I∩J, and v_p(I+J)=min, v_p(I∩J)=max.
as-functor: Natural isomorphism for ring isomorphisms; for finite S/R, p↦Πq^{e(q/p)}.
why: Dedekind: in ℤ[√−3], (2) is not a product of primes. I≠0
origin: native
compute: factor the norm or a generator, then Buchmann–Lenstra or Kummer–Dedekind
engines: Hecke: factor (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Ideal.jl) ; PARI: idealfactor (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: factor (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_ideal.py) ; GAP: Factors (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib FractionalIdeal.count ; UniqueFactorizationMonoid.normalizedFactors ; Ideal.uniqueFactorizationMonoid
needs: dedekind-domains.fractional-ideal 021.free-commutative-monoid
test: (6)=(2,1+√−5)²(3,1+√−5)(3,1−√−5) in ℤ[√−5]; not: 6 has a unique factorisation into elements there.
from: Mathlib RingTheory/DedekindDomain/Ideal ; survey 4.2

### dedekind-domains.valuation-at-prime
kind: map
statement: For p≠0: v_p(x)=exponent of p in xR, x∈K^×, v_p(0)=∞; R={x: v_p(x)≥0 ∀p}; R_p={v_p≥0}. For each x≠0 only finitely many v_p(x)≠0.
as-functor: Family of discrete valuations indexed by Max(R); divisor map div:K^×→Div(R) with kernel R^×.
why: p≠0
origin: derived dedekind-domains.ideal-factorisation
compute: factor xR, or multiply by an anti-uniformiser
engines: Nemo: valuation (https://github.com/Nemocas/Nemo.jl/blob/master/src/HeckeMoreStuff.jl) ; PARI: idealval, nfeltval (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: valuation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_ideal.py)
formal: mathlib IsDedekindDomain.HeightOneSpectrum.valuation ; IsDedekindDomain.HeightOneSpectrum
needs: dedekind-domains.ideal-factorisation unique-factorization-domains.multiplicity
test: v_{(1+i)}(2)=2 in ℤ[i]; not: v_p(x)=0 for all p implies x=1.
from: cap:valuations.nonarchimedean ; Mathlib RingTheory/DedekindDomain/AdicValuation

### dedekind-domains.class-group
kind: functor
statement: Cl(R)=Div(R)/{xR: x∈K^×}; exact: 1→R^×→K^×→Div(R)→Cl(R)→1. Two ideals have the same class iff they are isomorphic modules. Cl(R)=0 iff R is a PID iff a UFD.
as-functor: Functor on injective morphisms by I↦IS; naturally isomorphic to Pic.
why: finite for rings of integers of global fields; every abelian group is Cl(R) for some Dedekind R (Claborn)
origin: native
compute: number fields: Buchmann's relation method, correctness proven by Minkowski bound or under GRH; function fields: divisor class group
engines: Sage: class_group (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: class_group (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Clgp.jl), is_principal (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Clgp/Map.jl) ; PARI: bnfinit, bnfisprincipal (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib ClassGroup, toPrincipalIdeal, ClassGroup.equivPic, card_classGroup_eq_one_iff (finite class group: trivial iff PID), IsPrincipalIdealRing.of_isDedekindDomain_of_uniqueFactorizationMonoid, NumberField.classNumber ; new for exactness at K^× and for the class as isomorphism class of the ideal
needs: dedekind-domains.fractional-ideal 022.picard-group
test: Cl(ℤ[√−5])=ℤ/2; not: Cl is functorial with I↦I∩R for extensions.
from: api:047-A07 m:rings:class_group m:rings:class_number op:principal_ideal_domains:PrincipalIdealDomains.ParentMethods.class_group ; Mathlib RingTheory/ClassGroup

### dedekind-domains.two-generators
kind: theorem
statement: Every fractional ideal is generated by two elements, one of them any prescribed nonzero x∈I. For finitely many primes there is y∈K with prescribed v_p(y) and v_q(y)≥0 elsewhere. A Dedekind domain with finitely many primes is a PID.
as-functor: Choice of (x,y) for I; approximation is the surjectivity of R→ΠR/p^n.
why: Noetherian dimension 1: (x,y)² in k[x,y] needs 3 generators
origin: native
compute: random y tested by valuations, or by CRT
engines: Sage: gens_reduced (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_ideal.py) ; Hecke: is_principal (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Clgp/Map.jl) ; PARI: idealtwoelt, idealappr (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IsDedekindDomain.exists_sup_span_eq ; IsDedekindDomain.exists_forall_sub_mem_ideal
needs: dedekind-domains.ideal-factorisation 047.coprime-and-crt
test: (2,1+√−5) contains 2 and needs a second generator; not: one generator suffices in ℤ[√−5].
from: m:rings:gens_reduced ; PARI idealappr

### dedekind-domains.extension-and-ramification
kind: map
statement: S the integral closure of R in finite separable L/K, n=[L:K]: pS=Πq_i^{e_i}, f_i=[S/q_i:R/p], Σe_if_i=n. Galois case: e,f independent of i, efg=n. p ramifies iff some e_i>1 or a residue extension is inseparable, iff p divides the discriminant ideal.
as-functor: Max(S)→Max(R), q↦q∩R, with finite fibres; e and f are multiplicative in towers.
why: separable (or S finite over R) for the equality; otherwise Σe_if_i≤n
origin: native
compute: factor the defining polynomial mod p when p∤index; else Round 2 or Montes
engines: Hecke: prime_decomposition (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Ideal/Prime.jl), ramification_index, inertia_degree (https://github.com/thofma/Hecke.jl/blob/master/src/GenOrd/Ideal.jl) ; PARI: idealprimedec (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: primes_above (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py)
formal: mathlib Ideal.ramificationIdx ; Ideal.inertiaDeg ; Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn
needs: dedekind-domains.ideal-factorisation 022.integral-closure-in 023.extension-degree
test: In ℤ[i]: (2)=(1+i)², (3) inert, (5)=(2+i)(2−i); not: only finitely many primes split.
from: Mathlib NumberTheory/RamificationInertia ; Hecke prime_decomposition

### dedekind-domains.decomposition-groups
kind: constructor
statement: L/K Galois with group G, q|p: D_q={σ: σq=q}, I_q=ker(D_q→Gal(κ(q)/κ(p))), |D_q|=ef, |I_q|=e (perfect residue fields); Frobenius class in D_q/I_q for finite κ(p). Conjugate q give conjugate subgroups.
as-functor: G-equivariant map from primes over p to subgroups of G; higher groups G_i={σ: v_q(σx−x)≥i+1 for x∈S}.
why: Galois; perfect residue field for |I_q|=e
origin: native
compute: Galois group acting on factors mod p
engines: Hecke: decomposition_group, inertia_subgroup (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Ideal/Prime.jl) ; PARI: idealramgroups, idealfrobenius (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Ideal.inertia ; IsArithFrobAt
needs: dedekind-domains.extension-and-ramification 023.galois-correspondence
test: ℚ(i), q=(1+i): D=I=G; q=(3): I=1, D=G; not: Frobenius is defined at ramified primes as one element.
from: Mathlib RingTheory/Frobenius ; PARI idealramgroups

### dedekind-domains.norm-of-ideals
kind: functor
statement: N_{L/K}:Div(S)→Div(R), q↦p^{f(q/p)}, a group morphism with N(xS)=N(x)R and N(IS)=I^n. For finite residue fields the absolute norm N(I)=|S/I|, multiplicative.
as-functor: Transitive in towers; left inverse up to n-th power of extension; induces Cl(S)→Cl(R).
why: multiplicativity of |R/I| uses Dedekind: in ℤ[√−3], I=(2,1+√−3) has |R/I|=2, |R/I²|=8
origin: native
compute: determinant of the Hermite form
engines: Hecke: norm (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl), absolute_norm (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Elem.jl) ; PARI: idealnorm, rnfidealnormrel (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: norm (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_ideal.py)
formal: mathlib Ideal.relNorm ; Ideal.absNorm
needs: dedekind-domains.extension-and-ramification 022.trace-norm
test: N(2+i)=5; N((3))=9 in ℤ[i]; not: N(I) is the least positive integer in I (3∈(3)).
from: Mathlib RingTheory/Ideal/Norm

### dedekind-domains.different-and-discriminant
kind: constructor
statement: S^*={x∈L: Tr(xS)⊆R} is a fractional ideal containing S; 𝔇=(S^*)^{-1}; 𝔡=N(𝔇), the ideal generated by det Tr(b_ib_j). q|𝔇 iff q is ramified over R; v_q(𝔇)=e−1 if tame, ≥e if wild.
as-functor: Tower: 𝔇_{M/K}=𝔇_{M/L}·𝔇_{L/K}S_M; 𝔡_{M/K}=N(𝔡_{M/L})𝔡_{L/K}^{[M:L]}.
why: separable: otherwise Tr=0
origin: native
compute: trace matrix inverse; f'(α) when S=R[α]
engines: Hecke: different, codifferent (https://github.com/thofma/Hecke.jl/blob/master/src/GenOrd/GenOrd.jl), discriminant (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Order.jl) ; PARI: nfdisc (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: discriminant (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), relative_discriminant (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_rel.py)
formal: mathlib differentIdeal ; FractionalIdeal.dual
needs: dedekind-domains.fractional-ideal dedekind-domains.norm-of-ideals
test: ℤ[i]: 𝔇=(2), 𝔡=(4); not: 𝔡=(2).
from: m:rings:discriminant m:rings:relative_discriminant ; Mathlib RingTheory/DedekindDomain/Different

### dedekind-domains.modules-over
kind: theorem
statement: M f.g. over R of rank r: M≅R^{r−1}⊕I⊕⊕R/p_i^{e_i} for r≥1, I a nonzero ideal unique up to its class (Steinitz class); only the torsion part for r=0. f.g. torsion-free = projective = flat. Projective modules of infinite rank are free.
as-functor: Classified by rank, class in Cl(R) and torsion exponents; K_0(R)=ℤ⊕Cl(R).
why: Dedekind: ideals of k[x,y] are torsion-free and not projective
origin: native
compute: pseudo-Hermite and pseudo-Smith forms with coefficient ideals
engines: Hecke: pseudo_hnf, steinitz_form (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/LinearAlgebra.jl) ; PARI: nfhnf, nfsnf, rnfsteinitz (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IsDedekindDomain.flat_iff_torsion_eq_bot (flat iff torsion-free), Submodule.isInternal_prime_power_torsion (torsion part) ; new for the structure theorem and the Steinitz class
needs: dedekind-domains.class-group 058.finitely-generated 025.direct-sum
test: I⊕J≅R⊕IJ; not: (2,1+√−5) is a free ℤ[√−5]-module.
from: Mathlib Algebra/Module/DedekindDomain ; survey 4.2

### dedekind-domains.s-integers-and-s-units
kind: constructor
statement: For S⊂Max(R): R_S={x∈K: v_p(x)≥0 for p∉S}, a Dedekind domain with Max=Max(R)∖S; exact 1→R^×→R_S^×→ℤ^(S)→Cl(R)→Cl(R_S)→1.
as-functor: Functor in S; localisation of R when Cl(R) is torsion.
why: torsion class group for R_S to be a localisation of R
origin: native
compute: class group with discrete logarithms gives R_S^× and Cl(R_S)
engines: Sage: is_S_integral, is_S_unit (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_ideal.py), S_class_group, S_units (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: sunit_group (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Integer.jl) ; PARI: bnfunits, bnfsunit (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Set.integer ; Set.unit
needs: dedekind-domains.valuation-at-prime dedekind-domains.class-group
test: ℤ[1/2]^×={±2^n}; Cl(ℤ[√−5][1/2])=0; not: R_S^×→ℤ^(S) is always onto (for ℤ[√−5] and S={(2,1+√−5)} the image is 2ℤ).
from: cap:rationals.s-integrality m:rings:S_class_group m:rings:S_units

### dedekind-domains.order-in-field
kind: constructor
statement: An order is a subring A⊂L, finite as an R-module, with Frac(A)=L. Conductor 𝔣=(A:S) for S the integral closure, the largest ideal of S in A; ideals of A coprime to 𝔣 factor uniquely; [S:A] finite when residue fields are finite. Pic(A)→Cl(S) is surjective.
as-functor: Poset of orders under inclusion, with greatest element S (if S is finite over R).
why: non-maximal: ideals containing 𝔣 need not be invertible
origin: native
compute: Round 2, Round 4, Montes for S; overorders by linear algebra mod p
engines: Hecke: order (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Ideal.jl), maximal_order, conductor (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Order.jl), overorders (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Overorders.jl), picard_group (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/PicardGroup.jl) ; PARI: nfbasis (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: maximal_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py)
formal: mathlib conductor (of the order generated by one element) ; new for general orders and their ideals
needs: dedekind-domains.is-dedekind 022.integral-closure-in 047.conductor
test: ℤ[√−3]⊂ℤ[ω] has index 2 and conductor (2); not: ℤ[√−3] is maximal.
from: m:rings:maximal_order m:rings:order ; Hecke overorders

### dedekind-domains.maximal-at-prime
kind: decision
statement: R a Dedekind domain with fraction field K, L/K finite, S the integral closure of R in L, assumed finite over R, A⊆S an order, 𝔭 a maximal ideal of R. A is maximal at 𝔭 iff A_𝔭=S_𝔭. A=∩_𝔭A_𝔭, and A=S iff A is maximal at every 𝔭. Let I be the radical of 𝔭A. Then A is maximal at 𝔭 iff {x∈L : xI⊆I}=A locally at 𝔭 (Zassenhaus), and otherwise this ring is a strictly larger order. There is one order A' with A'_𝔭=S_𝔭 and A'_𝔮=A_𝔮 for 𝔮≠𝔭. S_𝔭 has a basis over R_𝔭.
as-functor: localization of orders at 𝔭; compatible with isomorphisms of L over K.
why: S finite over R: holds for L/K separable and can fail for inseparable L/K; without it A may have an infinite chain of larger orders.
origin: derived dedekind-domains.order-in-field 022.localization-at-prime
compute: iterate A↦(I:I) at the primes 𝔭 whose square divides the discriminant ideal of A
engines: PARI: nfbasis (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Hecke: pmaximal_overorder (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/MaxOrd/MaxOrd.jl)
formal: mathlib IsLocalization.integralClosure (S_𝔭 is the integral closure of R_𝔭), Submodule.eq_of_localization_maximal (equality from all localizations) ; new for the criterion of Zassenhaus, the order A' and the decision
needs: dedekind-domains.order-in-field 022.localization-at-prime 047.radical 047.colon
test: ℤ[√5] is maximal at every prime except 2, where the larger order is ℤ[(1+√5)/2]. not: an order of discriminant divisible by p² is not maximal at p (ℤ[i] has discriminant −4).
from: ; lean-categories #235
