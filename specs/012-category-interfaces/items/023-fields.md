# 023-fields: Fields
objects: commutative rings K with 1≠0 in which every non-zero element is a unit
morphisms: morphisms of commutative rings; each one is injective and commutes with inversion on K^×
kind: existence
paired-with: number-fields-with-generator and function-fields-with-coordinate choose a generator; no choice is made here
equality: of elements: decidable for the presentations of 023.finite-presentation, undecidable for computable reals; of morphisms: as maps, decidable on generators for finitely generated fields with decidable equality; isomorphism of fields: decidable for finite fields and for number fields (023.embeddings with equal degree), no algorithm is known for finitely generated fields over ℚ or F_p in general, where it is the birational equivalence problem
forgets-to: 023.to-commutative-rings 023.to-division-rings
parallel-routes: to rings through commutative rings or division rings: identity cell. To groups by (K,+) and by K^×: two functors with no invertible 2-cell, since (K,+)≇K^× for every field K (torsion).

### 023.is-field
kind: decision
statement: A commutative ring R is a field iff R≠0 and R^×=R∖{0}, iff R has exactly two ideals, iff (0) is a maximal ideal.
as-functor: Full subcategory of commutative rings; closed under filtered colimits; not under products, quotients other than the identity, or polynomial extension.
why: 1≠0 excludes the zero ring; ℚ×ℚ has the idempotent (1,0) without inverse; commutative: ℍ^×=ℍ∖{0} and ℍ is not a field
origin: native
compute: k[x]/(f): irreducibility of f; affine algebras: maximality; orders of number fields: never fields; finite rings: search
engines: Sage: is_field (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/fraction_field.py) ; GAP: IsField (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: isField (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib IsField ; Ring.isField_iff_isSimpleOrder_ideal ; Ideal.bot_isMaximal
needs: 020.units 022.to-rings
test: ℤ/5 is a field, ℤ/6 is not; not: ℤ/4 is the field with 4 elements.
from: api:023-A01 leaf:023-r01 cat:fields:Fields m:rings:Field m:rings:is_field op:fields:Fields.ParentMethods.is_field op:rings:Rings.ParentMethods.is_field op:integral_domains:IntegralDomains.ParentMethods.is_field op:fields:Fields.extra_super_categories

### 023.to-commutative-rings
kind: functor
statement: The inclusion Fields→CommRings, full and faithful, not surjective on objects.
as-functor: It has no left adjoint and no right adjoint: ℤ has the quotients F2 and F3 with no field mapping to both. Fields has no initial object, no terminal object and no binary products or coproducts in general.
why: not reflective: no field K carries ℤ→K through which both ℤ→F2 and ℤ→F3 factor
origin: native
compute: nothing to compute
engines: none
formal: new (adjoint failure)
needs: 023.is-field
test: Hom(ℚ,F5)=∅; not: ℚ×ℚ is the product in Fields.
from: api:023-A01 leaf:023-r01 ; survey 4.1

### 023.to-division-rings
kind: functor
statement: Fields are the division rings with ab=ba; the inclusion is full and faithful.
as-functor: The center D↦Z(D) is a retraction on objects, not a functor for all division ring maps.
why: ℂ→ℍ maps the centre ℂ into a noncentral subfield
origin: native
compute: nothing to compute
engines: none
formal: mathlib Field.toDivisionRing (the structure) ; new for the functor: Mathlib has no category of division rings
needs: 070.center 023.is-field
test: Z(ℍ)=ℝ; not: Z is functorial on ℂ→ℍ.
from: op:fields:Fields.extra_super_categories ; api 070 A02

### 023.prime-fields
kind: constructor
statement: ℚ, and F_p=ℤ/p for each prime p. For every field K there is exactly one of them with a (unique) map into K: ℚ if char K=0, F_p if char K=p. Its image is the least subfield of K.
as-functor: Fields is the disjoint union of the categories Fields_p, p=0 or prime; ℚ or F_p is initial in Fields_p.
why: prime: ℤ/4 is not a field
origin: native
compute: determine char K from 1; decidable equality in K gives a semi-decision only, so char is part of the data for infinite K
engines: Sage: prime_subfield (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_givaro.py), is_prime_field, RationalField (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; Nemo: prime_field (https://github.com/Nemocas/Nemo.jl/blob/master/src/HeckeMoreStuff.jl) ; GAP: PrimeField (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib ZMod, algebraRat.charP_zero ; new for uniqueness and the least subfield
needs: 023.is-field 020.characteristic
test: The prime field of F_8 is F2 and of ℚ(√2) is ℚ; not: there is a morphism F2→ℚ.
from: api:023-A01 leaf:023-r01 api:020-A13 leaf:020-r13 m:rings:is_prime_field op:rings:Rings.ParentMethods.is_prime_field op:fields:Fields.ParentMethods.prime_subfield m:rings:RationalField

### 023.units-and-inverse
kind: map
statement: K^×=K∖{0} as sets, and inversion K^×→K^×. Division K×K^×→K, (a,b)↦ab^{-1}, is defined for b≠0 only. φ(b^{-1})=φ(b)^{-1} for field morphisms.
as-functor: Natural isomorphism from the unit group to the nonzero elements; inversion is the inverse map of 013.
why: 0 has no inverse: the convention 0^{-1}=0 of Mathlib is a total extension and is not the partial map here
origin: native
compute: extended gcd in K[x]/(f) and ℤ/p; pair swap in fraction fields; needs a zero test
engines: AbstractAlgebra: inv (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl) ; GAP: Inverse (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: Mod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: invert (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib Units.mk0 ; inv_mul_cancel₀
needs: 023.is-field 020.units
test: 2/3 in F7 is 3; not: division by 0 returns an element.
from: api:023-A02 leaf:023-r02 api:023-A03 leaf:023-r03 cap:rationals.arithmetic

### 023.morphisms-are-injective
kind: theorem
statement: For fields K,L and a ring morphism φ:K→L, ker φ=0. More generally K→R is injective for every ring R≠0. Every morphism in Fields is a monomorphism; the epimorphisms are the purely inseparable (algebraic) extensions.
as-functor: Forgetful functor to sets sends all arrows to injections.
why: R≠0: K→0 has kernel K
origin: native
compute: nothing to compute
engines: none
formal: mathlib RingHom.injective
needs: 023.is-field 020.kernel
test: F_p→F_p, x↦x^p is injective; not: every epimorphism in Fields is an isomorphism (F_p(t^p)→F_p(t) is an epimorphism).
from: api:023-A01 leaf:023-r01 api:070-A02 leaf:070-r02

### 023.fraction-field
kind: universal
statement: For an integral domain R, Frac(R)=(R∖0)^{-1}R with ι:R→Frac(R) injective; each injective ring morphism R→L to a field factors uniquely through ι. a/b=c/d iff ad=bc.
as-functor: Left adjoint of the inclusion Fields→(integral domains with injective morphisms). Not defined on ℤ→F_p.
why: injective: ℤ→F_p does not extend to ℚ. Domain: ι is injective only if R has no zero-divisors
origin: derived 022.total-fractions
compute: pairs; canonical form when R has gcds with chosen normalisation, as numerator and denominator coprime
engines: Sage: fraction_field (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx), frac (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; AbstractAlgebra: fraction_field (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; Macaulay2: frac (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; SymPy: get_field (https://github.com/sympy/sympy/blob/master/sympy/polys/domains/domain.py)
formal: mathlib FractionRing ; IsFractionRing.lift ; IsFractionRing.injective
needs: 022.total-fractions 023.is-field 020.is-domain
test: Frac(ℤ[x]) contains x/(2x+1); Frac(ℤ[√−4])=ℚ(i); not: Frac applies to ℤ→ℤ/3.
from: cap:rings.fraction-field m:rings:fraction_field m:rings:frac m:rings:FractionField m:rings:FractionField_generic m:rings:FractionField_1poly_field m:rings:FractionFieldEmbedding m:rings:RingHomomorphism_from_fraction_field m:rings:function_field cat:quotient_fields:QuotientFields op:commutative_rings:CommutativeRings.ParentMethods.fraction_field op:integral_domains:IntegralDomains.ParentMethods.fraction_field op:fields:Fields.ParentMethods.fraction_field op:rings:Rings.MorphismMethods.extend_to_fraction_field m:rings:ring

### 023.integers-in-fractions
kind: map
statement: The partial inverse of ι:R→Frac(R), defined on x with x∈ι(R). For R=ℤ: q∈ℚ with denominator 1, q↦numerator. Its domain is the subring ι(R), on which it is a ring isomorphism.
as-functor: Section of ι over its image; not a morphism Frac(R)→R.
why: partial: 1/2 is not in its domain
origin: native
compute: divisibility test b|a in R
engines: Sage: FractionFieldEmbeddingSection (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/fraction_field.py) ; AbstractAlgebra: numerator (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/FunctionField.jl)
formal: mathlib IsFractionRing.injective ; IsLocalization.IsInteger
needs: 023.fraction-field
test: 6/3↦2; not: ℚ→ℤ, q↦⌊q⌋ is this map (it is not additive).
from: cap:rings.canonical-map-z-to-q m:rings:FractionFieldEmbeddingSection

### 023.fraction-derivation
kind: map
statement: A derivation d:R→M into a K-vector space, K=Frac(R), extends uniquely to K by d(a/b)=(b·da−a·db)/b². For R=k[S], the partial derivatives extend to k(S).
as-functor: Der(R,M)≅Der(K,M), natural in K-modules M: K⊗Ω_R≅Ω_K.
why: none
origin: derived 022.derivation-module 023.fraction-field
compute: quotient rule, then normal form
engines: Sage: derivative (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: derivative (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl) ; SymPy: diff (https://github.com/sympy/sympy/blob/master/sympy/core/function.py)
formal: mathlib KaehlerDifferential.isLocalizedModule_map (Ω of a localization), Derivation.liftKaehlerDifferential, Derivation.leibniz_div (the quotient formula for a derivation given on K) ; new for the extension and its uniqueness
needs: 022.derivation-module 023.fraction-field polynomial-rings.partial-derivative
test: d/dx(1/x)=−1/x²; not: d/dx is a ring morphism of k(x).
from: op:quotient_fields:QuotientFields.ElementMethods.derivative

### 023.subfield-lattice
kind: universal
statement: Subfields of L form a complete lattice under intersection; K(X) is the least subfield of L containing K and X⊆L; K(X)=Frac(K[X]). The composite of F_1,F_2⊆L is F_1(F_2).
as-functor: Closure operator on subsets; for K⊆L the intermediate fields are the subobjects of L in K-fields.
why: inside a common L: ℚ(2^{1/3}) and ℚ(ω2^{1/3}) have different composites for different embeddings
origin: native
compute: finite extensions: linear algebra; composite by a primitive element
engines: Hecke: compositum (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/NfAbs.jl) ; PARI: polcompositum (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Field (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IntermediateField.adjoin ; Subfield.closure
needs: 023.fraction-field 028.intersection
test: ℚ(√2,√3)=ℚ(√2+√3); not: K∪F is a subfield for incomparable K,F.
from: Mathlib FieldTheory/IntermediateField ; Hecke compositum

### 023.extension-degree
kind: map
statement: [L:K]=dim_K L for K→L, a cardinal ≥1. [M:K]=[M:L][L:K]. For L=K[x]/(f), f irreducible, it is deg f. L is finite over K iff finitely generated and algebraic.
as-functor: Multiplicative map from composable arrows of Fields to cardinals; isomorphisms have degree 1.
why: algebraic and finitely generated: K(x)/K and Q̄/ℚ are infinite
origin: native
compute: product of degrees along a tower; relative to a chosen base
engines: Sage: degree_over, relative_degree, is_finite_over (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ring_extension.pyx), absolute_degree (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx) ; Hecke: degree (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl), absolute_degree (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/neq.jl) ; GAP: DegreeOverPrimeField (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: poldegree (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Module.rank ; rank_mul_rank ; PowerBasis.finrank ; Module.finrank (value 0 for infinite degree)
needs: 023.to-commutative-rings 054.basis
test: [ℚ(√2,√3):ℚ]=4; not: [ℚ(2^{1/3},ω):ℚ]=3.
from: m:rings:degree_over m:rings:relative_degree m:rings:absolute_degree m:rings:is_finite_over m:rings:is_free_over m:rings:is_absolute

### 023.tower
kind: constructor
statement: A finite chain K_0→K_1→…→K_n with its composites; for bases (b_i) of K_1/K_0 and (c_j) of K_2/K_1 the family (b_ic_j) is a basis of K_2/K_0. The base, absolute base and least common base of two towers are vertices of the chain.
as-functor: Functor [n]→Fields; choice of bases gives an object of based modules over each vertex.
why: finite degree for a finite product basis
origin: native
compute: flatten a tower to a simple extension by a primitive element
engines: Sage: bases, absolute_base, common_base, tower_bases (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ring_extension.pyx) ; Hecke: absolute_simple_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfRel/absolute_field.jl), base_field (https://github.com/thofma/Hecke.jl/blob/master/src/ConCrv/ConCrv.jl)
formal: mathlib Module.Basis.smulTower ; IsScalarTower
needs: 023.extension-degree
test: 1,√2,√3,√6 is a basis of ℚ(√2,√3); not: a chain of fields has a canonical basis.
from: m:rings:base m:rings:absolute_base m:rings:common_base m:rings:bases m:rings:tower_bases m:rings:is_defined_over m:rings:basis_over m:rings:base_field

### 023.algebraic-element
kind: decision
statement: a∈L is algebraic over K if ker(K[x]→L, x↦a)≠0; then the monic generator f of the kernel is its minimal polynomial, K(a)≅K[x]/(f). Otherwise K(a)≅K(x). Algebraic elements form a subfield.
as-functor: Stable under L→L'; the minimal polynomial is invariant under K-embeddings of L.
why: K a field for a monic generator
origin: native
compute: linear dependence of 1,a,a²,…; for finite extensions the matrix of multiplication by a
engines: Sage: minpoly (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/algebraic_closure_finite_field.py) ; Hecke: minpoly (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl) ; PARI: minpoly (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: MinimalPolynomial (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: minimal_polynomial (https://github.com/sympy/sympy/blob/master/sympy/polys/numberfields/minpoly.py)
formal: mathlib IsAlgebraic ; minpoly ; IntermediateField.adjoinRootEquivAdjoin ; algebraicClosure
needs: 022.integral-element 023.extension-degree 022.polynomial-ring
test: √2+√3 has minimal polynomial x⁴−10x²+1; not: t is algebraic over ℚ in ℚ(t).
from: api:023-A08 leaf:023-r08 ; Mathlib FieldTheory/Minpoly

### 023.simple-extension
kind: constructor
statement: For monic irreducible f∈K[x], K[x]/(f) with root x̄. For L⊇K: K-embeddings K[x]/(f)→L correspond to roots of f in L.
as-functor: Represents the functor L↦{roots of f in L} on K-fields; two roots in the same L give embeddings that differ by an isomorphism of images.
why: irreducible: K[x]/(x²−1)≅K×K for char≠2
origin: derived 022.adjoin-root
compute: polynomials mod f
engines: Sage: root_field (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), field_extension (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_quotient_ring.py) ; Hecke: number_field (https://github.com/thofma/Hecke.jl/blob/master/ext/GAPExt/abelian_layer.jl) ; AbstractAlgebra: residue_field (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/ResidueField.jl) ; PARI: Mod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: AlgebraicExtension (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib AdjoinRoot ; AdjoinRoot.instField ; AdjoinRoot.equiv
needs: 022.adjoin-root 023.is-field 023.extension-degree
test: ℚ[t]/(t²+1) with i²=−1, automorphism i↦−i; not: ℚ[t]/(t²−1) is a field.
from: api:023-A06 leaf:023-r06 m:rings:root_field m:rings:field_extension m:rings:PolynomialQuotientRing_field

### 023.splitting-field
kind: constructor
statement: For f≠0 in K[x]: L⊇K in which f∈K[x] factors into linear factors and which is generated by the roots of f. It exists, is finite over K, and is unique up to a K-isomorphism that is not unique. [L:K] divides (deg f)!.
as-functor: No functor f↦L with values in K-fields; the isomorphism is a torsor under Gal(f).
why: f≠0: every element is a root of 0; uniqueness only up to Gal(f): complex conjugation on ℚ(i)
origin: native
compute: adjoin roots repeatedly, factoring over each step
engines: Sage: splitting_field (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; Hecke: splitting_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/NfAbs.jl) ; PARI: nfsplitting (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: SplittingField (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Polynomial.SplittingField ; Polynomial.IsSplittingField.algEquiv
needs: 023.simple-extension unique-factorization-domains.polynomial-factorisation
test: x³−2 over ℚ: degree 6; not: ℚ(2^{1/3}) splits x³−2.
from: m:rings:splitting_field

### 023.algebraic-closure
kind: constructor
statement: K̄⊇K algebraic over K in which every nonconstant polynomial has a root. Exists for every K; any two are K-isomorphic, not canonically: the isomorphisms form a torsor under Aut(K̄/K).
as-functor: Not a functor on Fields: no choice K↦K̄ with functorial maps exists. Every algebraic L/K embeds in K̄.
why: existence for all K uses a weak form of choice (ultrafilters); countable K with factorisation is constructive
origin: native
compute: K=ℚ: roots of irreducible integer polynomials with isolating discs; F_p: compatible tower; equality decidable there
engines: Sage: algebraic_closure (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; Oscar: algebraic_closure (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/AlgClosureFp.jl) ; Nemo: algebraic_closure (https://github.com/Nemocas/Nemo.jl/blob/master/src/calcium/qqbar.jl)
formal: mathlib AlgebraicClosure ; IsAlgClosure.equiv
needs: 023.algebraic-element 023.splitting-field
test: Q̄ contains √2+√3 as an exact element; not: ℂ is an algebraic closure of ℚ.
from: cap:fields.algebraic-closure m:rings:algebraic_closure op:fields:Fields.ParentMethods.algebraic_closure

### 023.is-algebraically-closed
kind: decision
statement: A field K is algebraically closed iff one of the equivalent conditions holds: every nonconstant polynomial in K[x] has a root in K; every irreducible polynomial has degree 1; every finite extension of K is trivial; K→K̄ is an isomorphism. If 1<[K̄:K]<∞, then K̄=K(√−1), K has characteristic 0 and K is real closed (Artin–Schreier).
as-functor: a full subcategory of fields, closed under isomorphisms; not closed under subfields.
why: 1<[K̄:K]<∞ in the last sentence: for K=ℚ the degree is infinite and K̄≠K(√−1).
origin: derived 023.algebraic-closure
compute: false for every field that is finitely generated over its prime field and for ℝ and ℚ_p, with an irreducible polynomial of degree ≥2 as witness; true for ℂ and for a field constructed as an algebraic closure
engines: none
formal: mathlib IsAlgClosed
needs: 023.algebraic-closure 023.extension-degree
test: ℚ̄ is algebraically closed, and ℚ̄∩ℝ is not, with [ℚ̄:ℚ̄∩ℝ]=2. not: some finite field is algebraically closed (1+∏_{a∈K}(x−a) has no root).
from: ; lean-categories #102

### 023.is-global-field
kind: decision
statement: A global field is a finite extension of ℚ, or a field that is finitely generated and of transcendence degree 1 over a finite field 𝔽_q. In the second case K is a finite extension of 𝔽_q(x) for every x∈K transcendental over 𝔽_q.
as-functor: a full subcategory of fields, closed under finite extensions and isomorphisms.
why: finite constant field: for ℂ(x) the residue fields are infinite and the completions are not locally compact; the finiteness conditions are the definition.
origin: derived 023.extension-degree 023.transcendence-degree
compute: from a finite presentation: characteristic and transcendence degree
engines: none
formal: mathlib NumberField, FunctionField
needs: 023.extension-degree 023.transcendence-degree 023.finite-presentation
test: ℚ(√2) and 𝔽_3(x) are global fields. not: ℚ(x) and ℚ_p are global fields.
from: ; lean-categories #102

### 023.embeddings
kind: constructor
statement: Hom_K(L,M) for K-fields. For L/K finite, |Hom_K(L,M)|≤[L:K], with equality iff L/K is separable and M contains a normal closure. For L=K(a): the roots of minpoly(a) in M.
as-functor: Hom functor of the slice K/Fields. It is a finite set with a free action of Aut_K(L) by precomposition.
why: separable: F_p(t^{1/p}) over F_p(t) has at most one K-embedding into any M, but degree p; finite for the count
origin: native
compute: roots of the minimal polynomial in M
engines: Sage: embeddings (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; Hecke: hom (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgCyc.jl), embeddings (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/InfinitePlaces.jl) ; PARI: nfisincl, nfisisom (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib AlgHom.card (L/K separable, target algebraically closed) ; new for a general target and for the inequality
needs: 023.simple-extension 023.extension-degree
test: Hom(ℚ(2^{1/3}),ℂ) has 3 elements and Hom(ℚ(2^{1/3}),ℝ) has 1; not: Hom_K(L,M) is a group when L≠M.
from: api:023-A08 leaf:023-r08 op:fields:Fields.ParentMethods.an_embedding ; Mathlib FieldTheory/PrimitiveElement

### 023.separable-and-perfect
kind: decision
statement: L/K algebraic is separable if every minimal polynomial has distinct roots (gcd(f,f')=1). K is perfect if every algebraic extension is separable: char 0, or char p with K^p=K. L/K has a largest separable subextension L_s, and L/L_s is purely inseparable.
as-functor: Separable extensions are closed under towers, composites and base change.
why: F_p(t): x^p−t is irreducible and inseparable
origin: native
compute: gcd(f,f'); K^p=K for finite fields is automatic
engines: Sage: is_perfect (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field.py) ; AbstractAlgebra: is_perfect (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Rings.jl) ; Hecke: is_separable (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib PerfectField ; Algebra.IsSeparable ; separableClosure
needs: 023.algebraic-element 022.frobenius polynomial-rings.partial-derivative
test: F_9 is perfect, F_3(t) is not; not: every field of characteristic p has inseparable extensions.
from: op:fields:Fields.ParentMethods.is_perfect ; Mathlib FieldTheory/Perfect

### 023.normal-and-galois
kind: decision
statement: L/K algebraic is normal if each irreducible f∈K[x] with a root in L splits in L; Galois if also separable. Finite L/K is Galois iff |Aut_K(L)|=[L:K]. The normal closure is the composite of all conjugates in K̄.
as-functor: Preserved by base change along composites and by enlarging K inside L; not by towers.
why: towers: ℚ⊂ℚ(√2)⊂ℚ(2^{1/4}), both steps Galois, the composite is not
origin: native
compute: factor minpoly over L
engines: Hecke: is_normal (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Ideal.jl), normal_closure (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/NfAbs.jl) ; PARI: galoisinit (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IsGalois ; Normal ; IntermediateField.normalClosure
needs: 023.separable-and-perfect 023.splitting-field 023.embeddings
test: ℚ(ζ_n)/ℚ is Galois; not: ℚ(2^{1/3})/ℚ is normal.
from: m:rings:automorphisms ; Mathlib FieldTheory/Galois

### 023.galois-correspondence
kind: comparison
statement: For L/K finite Galois with G=Gal(L/K): H↦L^H and F↦Gal(L/F) are inverse order-reversing bijections between subgroups and intermediate fields; [L:L^H]=|H|; H normal iff L^H/K is Galois, with group G/H. For infinite L/K use closed subgroups of the profinite group.
as-functor: Antiequivalence of the lattices; and F↦Hom_K(F,L) is an antiequivalence from intermediate K-fields to transitive G-sets.
why: Galois: for ℚ(2^{1/3}), Aut=1 with 2 intermediate fields. Closed: Gal(F̄_p/F_p)⊃⟨Frob⟩ is dense, not closed
origin: native
compute: Galois group as permutations of roots; fixed fields by resolvents
engines: Hecke: galois_group (https://github.com/thofma/Hecke.jl/blob/master/examples/LocalNorm.jl), fixed_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Subfields.jl) ; PARI: galoissubfields, galoisfixedfield, polgalois (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: GaloisGroup (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsGalois.intermediateFieldEquivSubgroup ; InfiniteGalois.IntermediateFieldEquivClosedSubgroup
needs: 023.normal-and-galois 023.subfield-lattice
test: Gal(x³−2)=S_3 with 4 proper nontrivial subgroups and fields; not: the correspondence is order-preserving.
from: Mathlib FieldTheory/Galois/Basic ; PARI galoissubfields

### 023.primitive-element
kind: constructor
statement: For L/K finite separable: a with L=K(a), found for infinite K and L=K(b,d) as a=b+cd with c∈K outside a finite set, for more generators by iteration, and for finite K as a generator of L^×. L/K finite is simple iff it has finitely many intermediate fields.
as-functor: A choice; pairs (L,a) form the category of simple extensions with generator.
why: separable: F_p(x,y)/F_p(x^p,y^p) has degree p² and is not simple ; K infinite in a=b+cd: truth, a small finite K may have every c excluded
origin: native
compute: try small combinations and compare the degree of the minimal polynomial
engines: Sage: gen (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/fraction_field.py) ; Hecke: absolute_primitive_element (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfRel/absolute_field.jl), simple_extension (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NonSimpleNumField/Field.jl) ; PARI: rnfequation (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: PrimitiveElement (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Field.exists_primitive_element, Field.exists_primitive_element_of_finite_bot, Field.exists_primitive_element_iff_finite_intermediateField (for L/K algebraic)
needs: 023.separable-and-perfect 023.subfield-lattice
test: √2+√3 generates ℚ(√2,√3); not: √6 does.
from: m:rings:RingExtensionWithGen ; Mathlib FieldTheory/PrimitiveElement

### 023.transcendence-degree
kind: map
statement: A transcendence basis B⊂L over K is a maximal algebraically independent subset; all have the same cardinality trdeg(L/K); L is algebraic over K(B); trdeg(M/K)=trdeg(M/L)+trdeg(L/K).
as-functor: Additive on towers; for affine domains A over K, dim A=trdeg(Frac A/K).
why: existence for infinite trdeg uses Zorn's lemma
origin: native
compute: elimination, or the rank of the Jacobian in characteristic 0
engines: Macaulay2: dim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; AbstractAlgebra: dim (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/FreeModule.jl)
formal: mathlib Algebra.trdeg ; IsTranscendenceBasis ; trdeg_add_eq
needs: 023.algebraic-element 022.krull-dimension
test: trdeg(ℚ(x,y)/ℚ)=2; {x²} is a transcendence basis of ℚ(x); not: L=K(B) for every transcendence basis B.
from: Mathlib RingTheory/AlgebraicIndependent/TranscendenceBasis

### 023.square-classes
kind: functor
statement: K^×/(K^×)² and more generally K^×/(K^×)^m. a is a square iff its class is 1; for char K≠2 the nontrivial classes correspond to quadratic extensions K(√a).
as-functor: Functor Fields→elementary abelian 2-groups, and to abelian groups of exponent dividing m.
why: char≠2: in char 2 separable quadratic extensions correspond to K/{x²+x}
origin: native
compute: F_q, q odd: 2 classes; ℝ: 2; ℚ_p: 4 for p odd, 8 for p=2; ℚ: sign and squarefree part; undecidable for general K
engines: Sage: is_square (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx), sqrt (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/algebraic_closure_finite_field.py) ; Hecke: is_square_with_sqrt (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Embedded.jl), is_power (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/Elem.jl) ; PARI: issquare, ispower (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IsSquare ; new (quotient functor)
needs: 023.units-and-inverse 012.units
test: ℚ(√8)=ℚ(√2), class of 8 is that of 2; not: 2 and 3 have the same class in ℚ^×.
from: api:023-A08 leaf:023-r08 ; Lam, Introduction to Quadratic Forms ch. II

### 023.real-and-complex-fields
kind: constructor
statement: ℝ and ℂ with ℚ→ℝ→ℂ. ℂ=ℝ[i]/(i²+1); conjugation σ fixes ℝ. For exact elements use algebraic numbers (minimal polynomial and isolating interval) with K→ℝ, K→ℂ chosen.
as-functor: Objects of 022 and 023; ℝ has one endomorphism, ℂ has 2^{2^{ℵ_0}} automorphisms of which two are continuous.
why: the embedding is data: ℚ(√2) has two embeddings in ℝ
origin: native
compute: arithmetic on computable reals; equality and sign undecidable; decidable on real algebraic numbers. Floating point numbers form no field
engines: Sage: AA (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/qqbar.py), RealIntervalField (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/abc.pyx) ; Nemo: real_field (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/Real.jl), ArbField, AcbField (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/ArbTypes.jl) ; PARI: conj (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Complex.instField ; Complex.conjAe
needs: 023.is-field 023.simple-extension
test: conj(2+3i)=2−3i; (√2)²=2 exactly; not: addition of 64-bit floating point numbers is associative.
from: api:022-A11 leaf:022-r11 api:023-A07 leaf:023-r07 api:023-A08 leaf:023-r08 ; survey 4.6

### 023.square-root-branches
kind: map
statement: The relation b²=a on K×K, with fibres of size 0, 1 or 2. For ℝ_{≥0} the section √a≥0; for ℂ the principal branch √a with Re>0, or Re=0 and Im≥0. √(ab)=√a√b holds on ℝ_{≥0} and fails on ℂ.
as-functor: A section of squaring over a stated domain; not a morphism of fields.
why: the ordered case uses the unique non-negative root; on ℂ no continuous section on ℂ^× exists
origin: native
compute: exact for algebraic numbers by sign or argument of isolated roots
engines: Sage: sqrt (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/algebraic_closure_finite_field.py) ; Hecke: sqrt (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/arf.jl) ; PARI: sqrt (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Real.sqrt ; Complex.cpow
needs: 023.real-and-complex-fields 023.square-classes
test: √4=2; √−1·√−1=−1; not: √((−1)(−1))=√−1·√−1 for the principal branch.
from: api:023-A08 leaf:023-r08 api:022-A11 leaf:022-r11

### 023.inclusion-factor-field
kind: theorem
statement: In a field gcd, lcm, quotient, remainder, factorisation are trivial: every nonzero a is a unit; gcd(a,b)=1 unless a=b=0; a=qb+0; K is a Euclidean domain with constant function on K^×; K is integrally closed, Noetherian of dimension 0.
as-functor: Inclusions of Fields into Euclidean domains and all categories below; the maps gcd etc. restrict from there.
why: normal form of a unit is 1, by the choice of the unit-normal form
origin: native
compute: zero test
engines: Sage: gcd, lcm, xgcd, quo_rem, factor, euclidean_degree (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/fields.py)
formal: mathlib Field.toEuclideanDomain
needs: 023.is-field euclidean-domains.is-euclidean
test: gcd(4,6)=1 in ℚ; not: gcd(4,6) in ℚ equals the gcd in ℤ.
from: op:fields:Fields.ElementMethods.gcd op:fields:Fields.ElementMethods.lcm op:fields:Fields.ElementMethods.xgcd op:fields:Fields.ElementMethods.quo_rem op:fields:Fields.ElementMethods.factor op:fields:Fields.ElementMethods.euclidean_degree op:fields:Fields.ParentMethods.is_integrally_closed

### 023.finite-presentation
kind: constructor
statement: K=Frac(k_0[x_1..x_n]/P) for a prime field k_0 and a prime ideal P with generators: every finitely generated field has this form. Elements are fractions of normal forms; a=0 and a^{-1} are computable.
as-functor: Essentially surjective from pairs (n,P) onto finitely generated fields; morphisms K→L are generic points: tuples in L^n satisfying P and generic for it.
why: finitely generated: Q̄ and ℝ are not
origin: native
compute: Gröbner basis of P; factorisation of polynomials over K is computable (Kronecker, Trager) when k_0 is prime
engines: AbstractAlgebra: fraction_field (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; Macaulay2: frac (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: ring (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: 023.fraction-field groebner-ideals.normal-form
test: Frac(ℚ[x,y]/(y²−x³))≅ℚ(t); not: every field homomorphism from K is determined by where it sends k_0.
from: api:023-A08 leaf:023-r08 ; survey 4.1

### 023.relative-algebraic-closure
kind: functor
statement: For K→L, F={a∈L : a algebraic over K} is an intermediate field, the algebraic closure of K in L, and an element of L algebraic over F lies in F. The elements of L that are algebraic and separable over K form an intermediate field F_s⊆F. If L is finitely generated over K, then [F:K]<∞.
as-functor: K-fields→K-fields, L↦F_L; a K-morphism L→L' maps F_L into F_{L'}; a subfunctor of the identity with F∘F=F.
why: finitely generated for [F:K]<∞: truth, K̄/K is algebraic and may be infinite
origin: derived 023.to-commutative-rings 022.integral-closure-in ; over a field integral means algebraic
compute: L finitely generated over ℚ or F_p by a presentation: primary decomposition of the presentation over extensions of K, or the constants of an integral closure
engines: Sage: constant_field, exact_constant_field (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py)
formal: mathlib algebraicClosure, algebraicClosure.algebraicClosure_eq_bot, separableClosure, separableClosure_le ; new for [F:K]<∞ when L is finitely generated (Algebra.finite_of_essFiniteType_of_isAlgebraic needs F itself finitely generated)
needs: 023.to-commutative-rings 022.integral-closure-in 023.algebraic-element 023.separable-and-perfect
test: the algebraic closure of ℚ in ℚ(x) is ℚ, in ℝ it is ℝ∩ℚ̄. not: F is algebraically closed (F=ℚ for L=ℚ(x)).
from: Mathlib FieldTheory/AlgebraicClosure ; Mathlib FieldTheory/SeparableClosure

### 023.linearly-disjoint
kind: decision
statement: Intermediate fields F_1,F_2 of L/K are linearly disjoint over K iff F_1⊗_K F_2→L, a⊗b↦ab, is injective, iff every K-independent family in F_1 is F_2-independent. If [F_1:K] and [F_2:K] are finite this holds iff [F_1F_2:K]=[F_1:K][F_2:K]. It implies F_1∩F_2=K; the converse holds if one of F_1,F_2 is finite Galois over K.
as-functor: A down-closed symmetric relation on the poset of intermediate fields of L/K, preserved and reflected by K-embeddings L→L'.
why: finite degrees: truth, F_1=F_2=ℚ̄ has [F_1F_2:ℚ]=ℵ_0=ℵ_0·ℵ_0 and is not disjoint. Galois: truth, ℚ(2^{1/3}) and ℚ(ω2^{1/3}) meet in ℚ and have composite of degree 6≠9
origin: native
compute: finite extensions of ℚ, F_p or finitely generated fields: rank of the products of two bases
engines: PARI: polcompositum (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IntermediateField.LinearDisjoint ; IntermediateField.LinearDisjoint.finrank_sup ; IntermediateField.LinearDisjoint.inf_eq_bot
needs: 023.subfield-lattice 023.extension-degree 023.normal-and-galois 025.tensor
test: ℚ(√2) and ℚ(√3) in ℝ are linearly disjoint over ℚ. not: F_1∩F_2=K implies linearly disjoint.
from: Mathlib FieldTheory/LinearDisjoint

### 023.absolute-galois-group
kind: functor
statement: For a separable closure K^s of K, G_K=Aut_K(K^s)=lim Gal(L/K) over the finite Galois L/K inside K^s, a profinite group; restriction Aut_K(K̄)→G_K is an isomorphism. A morphism σ:K→K' with an extension σ^s:K^s→K'^s gives a continuous homomorphism G_{K'}→G_K, g↦(σ^s)⁻¹∘g∘σ^s; another extension changes it by an inner automorphism of G_K.
as-functor: From pairs (K,K^s) with pairs (σ,σ^s), contravariant, to profinite groups; from Fields^op only to profinite groups with continuous homomorphisms up to conjugation in the target.
why: K^s is chosen data: truth, two choices identify G_K only up to an inner automorphism; its existence for every K uses choice
origin: native
compute: not computable as a whole; each finite quotient Gal(f) for f separable over a number field or a finite field is
engines: none
formal: mathlib Field.absoluteGaloisGroup ; Field.absoluteGaloisGroup.map ; InfiniteGalois.profiniteGalGrpIsoLimit
needs: 023.galois-correspondence 023.algebraic-closure 023.separable-and-perfect
test: G_ℝ≅ℤ/2, and G_{F_q}≅lim ℤ/n is topologically generated by x↦x^q. not: x↦x^q generates G_{F_q} as an abstract group.
from: Mathlib FieldTheory/AbsoluteGaloisGroup

### 023.hilbert-90
kind: theorem
statement: L/K finite Galois with group G. Every f:G→L^× with f(gh)=f(g)·g(f(h)) is g↦g(a)/a for some a∈L^×; every f:G→L with f(gh)=f(g)+g(f(h)) is g↦g(a)−a for some a∈L. If G=⟨σ⟩ is cyclic: N_{L/K}(x)=1 iff x=σ(b)/b with b∈L^×, and Tr_{L/K}(x)=0 iff x=σ(b)−b.
as-functor: H¹(G,L^×)=0 and H¹(G,L)=0 for the G-modules L^× and L; the element a is unique up to K^× (resp. K).
why: finite: for infinite L/K the cocycles must be continuous, truth: a discontinuous homomorphism G→{±1} is a cocycle and no coboundary. Cyclic: truth, for G not cyclic there is no single σ
origin: native
compute: the inverse of a is a nonzero Poincaré sum Σ_g f(g)g(c), c in a K-basis of L
engines: none
formal: mathlib groupCohomology.isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units ; groupCohomology.exists_div_of_norm_eq_one ; new for the additive form
needs: 023.normal-and-galois 023.units-and-inverse 022.trace-norm
test: in ℚ(i), (3+4i)/5 has norm 1 and is σ(b)/b for b=2−i. not: every x∈L^× of trace 0 has norm 1.
from: Mathlib RepresentationTheory/Homological/GroupCohomology/Hilbert90

### 023.kummer-theory
kind: comparison
statement: n≥1 and K contains a primitive n-th root of unity (so char K∤n). Δ↦K(a^{1/n}:a∈Δ) is an inclusion-preserving bijection from subgroups K^{×n}⊆Δ⊆K^× to the abelian extensions of K in K^s of exponent dividing n, with Gal≅Hom(Δ/K^{×n},μ_n), g↦(a↦g(α)/α, α^n=a). So K^×/K^{×n}≅Hom_cont(G_K,μ_n), and the cyclic extensions of degree n are K(a^{1/n}) with a of order n in K^×/K^{×n}.
as-functor: Isomorphism of posets; K^×/K^{×n}≅Hom_cont(G_K,μ_n) is natural in K among fields with the given root of unity.
why: roots of unity: truth, the cyclic cubic field ℚ(ζ_7+ζ_7⁻¹) is not ℚ(a^{1/3}), which has a nonreal conjugate
origin: native
compute: Δ/K^{×n} finite and generated by given elements of a number field or finite field: factor x^n−a and compute relations modulo n-th powers
engines: PARI: rnfkummer (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib isCyclic_tfae ; autEquivZmod (cyclic case; the correspondence for general Δ is new from 023.hilbert-90)
needs: 023.hilbert-90 023.square-classes 023.absolute-galois-group 022.roots-of-unity
test: ℚ(√2,√3)/ℚ corresponds to Δ=⟨2,3⟩ℚ^{×2} with group (ℤ/2)². not: every cyclic extension of ℚ of degree 3 is ℚ(a^{1/3}).
from: Mathlib FieldTheory/KummerExtension

### 023.artin-schreier
kind: comparison
statement: char K=p>0 and ℘(x)=x^p−x, an additive map K→K with kernel F_p. Δ↦K(℘⁻¹(Δ)) is an inclusion-preserving bijection from subgroups ℘(K)⊆Δ⊆K to the abelian extensions of K in K^s of exponent dividing p, and K/℘(K)≅Hom_cont(G_K,F_p), a↦(g↦g(α)−α, ℘(α)=a). The cyclic extensions of degree p are K(α) with α^p−α=a∉℘(K).
as-functor: K/℘(K)≅Hom_cont(G_K,F_p) natural in K of characteristic p; isomorphism of posets.
why: characteristic p: truth, otherwise ℘ is not additive; degree p² and higher need Witt vectors: truth, F_{q^{p²}}/F_q is cyclic and not of exponent p
origin: native
compute: K finite, or a rational function field over a finite field: decide a∈℘(K) by linear algebra over F_p and partial fractions
engines: none
formal: new from 023.hilbert-90 (additive form) and 023.absolute-galois-group
needs: 023.hilbert-90 023.absolute-galois-group 023.separable-and-perfect
test: x²+x+1 over F_2 gives F_4, and F_q/℘(F_q)≅F_p by the trace. not: x^p−x−a is irreducible over every K of characteristic p for a≠0 (a=t^p−t in F_p(t)).
from: Lang, Algebra VI §6 and §8

### 023.cyclotomic-extension
kind: constructor
statement: For n≥1 with n≠0 in K, the splitting field K(μ_n) of x^n−1 is K(ζ) for any primitive n-th root ζ, is Galois over K, and χ:Gal(K(μ_n)/K)→(ℤ/n)^×, g(ζ)=ζ^{χ(g)}, is an injective homomorphism independent of ζ. It is surjective iff Φ_n is irreducible over K. For n=p^r m with p=char K, p∤m: K(μ_n)=K(μ_m).
as-functor: Characters χ_n are compatible for m|n and natural in K; together they give the cyclotomic character of G_K.
why: n≠0 in K: truth, in characteristic p there is no element of order p in K^×
origin: derived 023.splitting-field 022.roots-of-unity
compute: K a number field or finite field: factor Φ_n over K; for K=F_q the image of χ is ⟨q⟩
engines: PARI: polcyclo (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: CyclotomicField (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsCyclotomicExtension ; IsPrimitiveRoot.autToPow_injective ; IsCyclotomicExtension.autEquivPow
needs: 023.splitting-field 023.normal-and-galois 022.roots-of-unity polynomial-rings.cyclotomic
test: Gal(ℚ(μ_n)/ℚ)≅(ℤ/n)^× for all n, and [F_2(μ_7):F_2]=3. not: Gal(K(μ_n)/K)≅(ℤ/n)^× for every K.
from: Mathlib NumberTheory/Cyclotomic/Gal
