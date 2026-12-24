# number-fields: Number fields
objects: fields K with [K:ℚ] finite
morphisms: field morphisms (all are ℚ-linear and injective)
kind: existence
paired-with: number-fields-with-generator (a chosen primitive element); functor number-fields-with-generator.forget-generator
equality: isomorphism of fields, decidable by finding roots of a defining polynomial; Hom(K,L) is a finite set
forgets-to: number-fields.to-fields number-fields.ring-of-integers
parallel-routes: O_K as integral closure of ℤ and as the intersection of all valuation rings of K: identity. Class group as Cl(O_K) and as Pic(O_K): dedekind-domains.class-group.

### number-fields.is-number-field
kind: decision
statement: char K=0 and dim_ℚK<∞; equivalently K=ℚ[x]/(f), f irreducible.
as-functor: Full subcategory of Fields; closed under subfields, finite extensions and composites in a common field.
why: finite: ℚ(π), Q̄ are not
origin: native
compute: from generators and relations: dimension of ℚ[x_1..x_n]/I and primality
engines: GAP: IsNumberField (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: number_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/NfAbs.jl)
formal: mathlib NumberField
needs: 023.extension-degree 023.prime-fields
test: ℚ(√2,√3) is one; not: ℝ is one.
from: cat:number_fields:NumberFields m:rings:number_field m:rings:field_extension

### number-fields.to-fields
kind: functor
statement: Full inclusion into Fields; every object receives exactly one morphism from ℚ, the initial object.
as-functor: No terminal object, binary products and coproducts do not exist in general (ℚ(i)⊔ℚ(i) does not; K⊔ℚ=K does); K⊗_ℚL is a product of number fields.
why: K⊗L is a field only when one defining polynomial stays irreducible over the other
origin: native
compute: nothing to compute
engines: none
formal: mathlib NumberField, Rat.numberField
needs: number-fields.is-number-field
test: ℚ(i)⊗ℚ(i)≅ℚ(i)×ℚ(i); not: ℚ(i)⊗ℚ(i) is a number field.
from: op:number_fields:NumberFields.super_categories

### number-fields.embeddings
kind: constructor
statement: Hom(K,ℂ) has n=[K:ℚ] elements; r_1 real ones, 2r_2 non-real in conjugate pairs; n=r_1+2r_2; signature (r_1,r_2). K⊗ℝ≅ℝ^{r_1}×ℂ^{r_2}. Hom(K,L)=roots of f in L; Aut(K)=Hom(K,K).
as-functor: K↦Hom(K,ℂ) is contravariant; restriction Hom(L,ℂ)→Hom(K,ℂ) is surjective with fibres of size [L:K].
why: count equals n since char 0 is separable
origin: native
compute: isolated roots of f; Sturm sequence for r_1
engines: Sage: complex_embeddings (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), signature, automorphisms, embeddings (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: complex_embeddings (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/ComplexEmbeddings/Generic.jl), signature (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Field.jl), automorphism_list (https://github.com/thofma/Hecke.jl/blob/master/src/Grp/Morphisms.jl) ; PARI: nfgaloisconj, polsturm (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib NumberField.Embeddings.card, NumberField.InfinitePlace.nrRealPlaces, NumberField.InfinitePlace.card_add_two_mul_card_eq_rank (n = r_1 + 2r_2), NumberField.Embeddings.range_eval_eq_rootSet_minpoly, NumberField.mixedEmbedding (K → ℝ^{r_1}×ℂ^{r_2})
needs: number-fields.is-number-field 023.embeddings
test: x³−2: signature (1,1); ℚ(√5): (2,0); not: ℚ(2^{1/3}) has 3 automorphisms.
from: m:rings:signature m:rings:complex_embedding m:rings:complex_embeddings m:rings:embeddings m:rings:automorphisms m:rings:defining_morphism cap:number-fields.core-and-arithmetic

### number-fields.norm-trace-charpoly
kind: map
statement: For a∈K: matrix of multiplication by a on K over ℚ; N(a)=det=Πσ(a), Tr(a)=Σσ(a), charpoly=Π(x−σ(a))=minpoly(a)^{[K:ℚ(a)]}.
as-functor: N:K^×→ℚ^× and Tr:K→ℚ are group morphisms, transitive in towers.
why: none
origin: derived 022.trace-norm
compute: resultants: N(g(α))=Res(f,g) for monic f
engines: Sage: norm (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_element.pyx), trace, charpoly (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_element.pyx) ; Hecke: norm, tr, charpoly (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Elem.jl) ; PARI: norm, trace, charpoly (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Norm, Trace (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Algebra.norm ; Algebra.trace ; Algebra.norm_eq_prod_embeddings
needs: 022.trace-norm number-fields.embeddings polynomial-rings.resultant
test: N(1+√2)=−1, Tr=2; for K=ℚ, N(q)=Tr(q)=q; not: N(a+b)=N(a)+N(b).
from: cap:number-fields.degree-one-case cap:number-fields.core-and-arithmetic

### number-fields.ring-of-integers
kind: functor
statement: O_K={a∈K: monic integer polynomial kills a}, free of rank n over ℤ, a Dedekind domain with Frac=K and finite residue fields.
as-functor: Functor to Dedekind domains with injective morphisms; O_L∩K=O_K.
why: free of finite rank because the trace form is nondegenerate; not always ℤ[a] for one a (Dedekind's cubic x³−x²−2x−8)
origin: derived 022.integral-closure-in
compute: Round 2, Round 4, Montes; needs the squares dividing disc(f)
engines: Sage: ring_of_integers, maximal_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_base.pyx), integral_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: maximal_order (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/MaxOrd/MaxOrd.jl), ring_of_integers (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/MaxOrd/MaxOrd.jl) ; PARI: nfbasis, nfinit (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib NumberField.RingOfIntegers ; IsDedekindDomain
needs: 022.integral-closure-in dedekind-domains.is-dedekind number-fields.is-number-field
test: O of ℚ(√5) is ℤ[(1+√5)/2]; O_ℚ=ℤ; not: O of ℚ(√5) is ℤ[√5].
from: m:rings:ring_of_integers m:rings:maximal_order cap:number-fields.core-and-arithmetic cap:number-fields.degree-one-case

### number-fields.discriminant
kind: map
statement: d_K=det(Tr(b_ib_j)) for a ℤ-basis of O_K; independent of the basis; sign (−1)^{r_2}; p|d_K iff p ramifies; d_L=±N(𝔡_{L/K})d_K^{[L:K]}. disc(f)=[O_K:ℤ[α]]²d_K. d_K≡0,1 mod 4.
as-functor: Invariant of isomorphism classes; only finitely many K with |d_K|≤X (Hermite).
why: |d_K|>1 for K≠ℚ (Minkowski)
origin: derived dedekind-domains.different-and-discriminant
compute: with O_K
engines: Sage: discriminant (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), absolute_discriminant, relative_discriminant (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_rel.py) ; Hecke: discriminant (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Order.jl), absolute_discriminant (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/SimpleNumField/Field.jl) ; PARI: nfdisc (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Discriminant (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib NumberField.discr, NumberField.discr_eq_discr (any ℤ-basis), NumberField.sign_discr, NumberField.not_dvd_discr_iff_isUnramifiedIn, NumberField.discr_dvd_discr (divisibility in towers), NumberField.finite_of_discr_bdd (Hermite, inside a fixed field) ; new d_K ≡ 0,1 mod 4
needs: number-fields.ring-of-integers dedekind-domains.different-and-discriminant
test: ℚ(i): −4; ℚ(√5): 5; x³−x²−2x−8: −503 with index 2; not: d_K=disc(f) for every f.
from: m:rings:absolute_discriminant m:rings:discriminant m:rings:relative_discriminant cap:number-fields.degree-one-case

### number-fields.places
kind: constructor
statement: Places: nonzero primes of O_K (finite), r_1 real and r_2 complex. Normalised |·|_v: N(p)^{−v_p(x)}, |σ(x)|, |σ(x)|²; Π_v|x|_v=1. Completions K_v: finite extensions of ℚ_p, ℝ or ℂ.
as-functor: Places(L)→Places(K) surjective with finite fibres; Σ_{w|v}[L_w:K_v]=[L:K].
why: x≠0 for the product formula
origin: native
compute: primes above p by dedekind-domains.extension-and-ramification; infinite ones from isolated roots
engines: Sage: places (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), primes_above (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: infinite_places (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/InfinitePlaces.jl), prime_ideals_over (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Ideal.jl) ; PARI: idealprimedec (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib NumberField.InfinitePlace, NumberField.FinitePlace, NumberField.prod_abs_eq_one
needs: number-fields.embeddings number-fields.ring-of-integers valued-fields.ostrowski-and-product-formula
test: ℚ(i) has one infinite place, complex; over 5 two places; not: every finite place of ℚ has n places above it.
from: m:rings:places cap:number-fields.degree-one-case

### number-fields.ideals-enumerated
kind: constructor
statement: O_K has finitely many ideals of each norm; r_K(n)=#{I: N(I)=n}, multiplicative in n. Primes ordered by norm (ties by p and residue polynomial) give an enumeration of Max(O_K).
as-functor: Countable set with a chosen enumeration by norm; functorial for isomorphisms that preserve the tie rule.
why: norm finite since residue fields are finite
origin: native
compute: factor p for all p up to the bound
engines: Sage: primes_of_bounded_norm_iter (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py), primes_of_bounded_norm, ideals_of_bdd_norm (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: prime_ideals_up_to (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Ideal/Prime.jl) ; PARI: ideallist (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Ring.HasFiniteQuotients.finite_absNorm_eq
needs: dedekind-domains.norm-of-ideals integer-ring.primes 046.enumeration
test: ℤ[i]: norms of primes 2,5,5,9,13,13,17,17; not: 3 has a prime of norm 3 in ℤ[i].
from: m:rings:primes_of_bounded_norm_iter ; Mathlib RingTheory/Ideal/Norm

### number-fields.class-group
kind: constructor
statement: Cl(K)=Cl(O_K), finite; h_K its order. Each class contains an ideal of norm ≤√|d_K|·(4/π)^{r_2}n!/n^n. h_K=1 iff O_K is a PID.
as-functor: K↦Cl(K) covariant by extension, contravariant by norm; norm∘extension=[L:K].
why: finiteness uses finite residue fields and Minkowski's theorem
origin: derived dedekind-domains.class-group
compute: Buchmann: relations among small primes; unconditional check up to Minkowski's bound, otherwise under GRH
engines: Sage: class_group (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), class_number (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: class_group (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Clgp.jl) ; PARI: bnfinit, quadclassunit, bnfcertify (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib NumberField.classNumber, NumberField.exists_ideal_in_class_of_norm_le (Minkowski bound), NumberField.classNumber_eq_one_iff
needs: dedekind-domains.class-group number-fields.ring-of-integers number-fields.discriminant
test: h(ℚ(√−23))=3, h(ℚ)=1; not: h(ℚ(√−5))=1.
from: m:rings:class_group m:rings:class_number cap:number-fields.core-and-arithmetic cap:number-fields.degree-one-case

### number-fields.units
kind: constructor
statement: O_K^×≅μ_K×ℤ^{r_1+r_2−1}; a∈O_K is a unit iff N(a)=±1. Fundamental units are a choice of basis modulo torsion; the regulator R_K=|det(log|ε_i|_v)| (one place omitted) does not depend on it.
as-functor: Functor; the log embedding O_K^×→ℝ^{r_1+r_2} has kernel μ_K and image a lattice in the trace-zero hyperplane.
why: r_1+r_2−1=0 exactly for ℚ and imaginary quadratic fields
origin: native
compute: with class group; continued fractions for real quadratic
engines: Sage: unit_group (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), units (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), regulator (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: unit_group (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Clgp.jl), regulator (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Clgp.jl), torsion_units (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/TorsionUnits.jl) ; PARI: bnfunits, quadunit, bnfinit (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib NumberField.Units.regulator, NumberField.isUnit_iff_norm, NumberField.Units.fundSystem (a chosen fundamental system), NumberField.Units.exist_unique_eq_mul_prod (Dirichlet)
needs: number-fields.ring-of-integers number-fields.embeddings 020.units
test: ℤ[√2]^×=±(1+√2)^ℤ; not: ℤ[√3]^×=±(1+√3)^ℤ (N=−2).
from: m:rings:units cap:number-fields.core-and-arithmetic ; Mathlib NumberTheory/NumberField/Units/DirichletTheorem

### number-fields.selmer-group
kind: constructor
statement: For finite S⊂Max(O_K), m≥2: K(S,m)={x∈K^×: m|v_p(x) for p∉S}/(K^×)^m, finite; exact 0→O_S^×/m→K(S,m)→Cl(O_S)[m]→0. For K=ℚ: generated by −1 and the primes of S when m even, by S when m odd.
as-functor: Covariant in K and S; a subfunctor of K^×/(K^×)^m; for m=p prime an F_p-space with coordinates on the subgroup.
why: S finite for finiteness
origin: native
compute: S-units and m-torsion of the S-class group
engines: Sage: selmer_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py), selmer_space, selmer_group_iterator (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: pselmer_group (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Selmer.jl) ; PARI: bnfsunit (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IsDedekindDomain.selmerGroup
needs: dedekind-domains.s-integers-and-s-units 023.square-classes number-fields.units
test: ℚ({2},2)={1,−1,2,−2}; not: 3∈ℚ({2},2).
from: cap:number-fields.selmer-group m:rings:selmer_generators m:rings:selmer_space m:rings:selmer_group_iterator m:rings:S_units m:rings:S_class_group

### number-fields.norm-equation
kind: decision
statement: Given L/K and a∈K: is a=N_{L/K}(x), x∈L? For L/K cyclic: iff a is a local norm at all places (Hasse). For x∈O_L: finitely many solutions modulo units.
as-functor: a∈N(L^×), a subgroup of K^×.
why: cyclic: for ℚ(√13,√17)/ℚ, 25 is a local norm everywhere and not a global norm
origin: native
compute: Simon's S-unit method for Galois L/K; relative norms by bnfisintnorm
engines: Sage: is_norm (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_element.pyx) ; Hecke: norm_equation (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/neq.jl), is_norm (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/norm_eqn.jl) ; PARI: bnfisnorm, bnfisintnorm, rnfisnorm (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Norm (https://docs.gap-system.org/doc/ref/chap0.html)
formal: new
needs: number-fields.norm-trace-charpoly number-fields.selmer-group
test: 5=N(2+i) from ℚ(i); not: 3 is a norm from ℚ(i).
from: cap:number-fields.norm-equation ; Cassels–Fröhlich, exercise 5

### number-fields.galois-and-frobenius
kind: constructor
statement: Gal(K^{gal}/ℚ) as a permutation group on the n embeddings. For p unramified the Frobenius class has cycle type the degrees of f mod p; its density is |C|/|G| (Chebotarev).
as-functor: Conjugation-invariant map from unramified primes to classes of G.
why: unramified; p∤disc(f) for the reading from f mod p
origin: native
compute: Stauduhar's resolvents; n≤11 by tables, higher by subfields
engines: Sage: galois_group (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: galois_group (https://github.com/oscar-system/Oscar.jl/blob/master/src/NumberTheory/GaloisGrp/GaloisGrp.jl) ; PARI: polgalois, galoisinit (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: GaloisGroup, ProbabilityShapes (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsArithFrobAt ; new (Chebotarev)
needs: 023.galois-correspondence dedekind-domains.decomposition-groups
test: x³−2 mod 7 is irreducible, so Frobenius at 7 is a 3-cycle in S_3; not: a polynomial reducible modulo every prime is reducible over ℚ (x⁴+1).
from: cap:number-fields.core-and-arithmetic ; PARI polgalois

### number-fields.dedekind-zeta
kind: constructor
statement: ζ_K(s)=Σ_I N(I)^{−s}=Π_p(1−N(p)^{−s})^{−1}, Re s>1; meromorphic on ℂ, simple pole at 1 with residue 2^{r_1}(2π)^{r_2}h_KR_K/(w_K√|d_K|).
as-functor: Invariant of K under isomorphism; arithmetically equivalent non-isomorphic fields exist in degree 7.
why: Re s>1 for convergence
origin: native
compute: coefficients from splitting of primes; values by functional equation to finite precision
engines: Sage: zeta_function (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/number_fields.py) ; PARI: lfuncreate, dirzetak (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib NumberField.dedekindZeta (the Dirichlet series), NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT (class number formula for real s → 1⁺) ; new Euler product and meromorphic continuation
needs: number-fields.class-group number-fields.units number-fields.ideals-enumerated
test: ζ_{ℚ(i)}(s)=ζ(s)L(χ_4,s), residue π/4; not: ζ_K determines K up to isomorphism.
from: op:number_fields:NumberFields.ParentMethods.zeta_function ; Mathlib NumberTheory/NumberField/DedekindZeta

### number-fields.class-field-theory
kind: theorem
statement: For a modulus m (ideal and set of real places): ray class group Cl_m=I(m)/P_m, finite. Abelian L/K with conductor dividing m ↔ subgroups of Cl_m, Artin map Cl_m→Gal(L/K), p↦Frob_p surjective with kernel the norm group. m=1: Hilbert class field, group Cl(K).
as-functor: Antiequivalence between abelian extensions in K^{ab} and open finite-index subgroups of the idele class group.
why: abelian; finite index
origin: native
compute: Kummer theory after adjoining roots of unity; complex multiplication for imaginary quadratic
engines: Hecke: ray_class_group (https://github.com/thofma/Hecke.jl/blob/master/src/AssociativeAlgebraOrders/RayClassGroup.jl), ray_class_field, hilbert_class_field (https://github.com/thofma/Hecke.jl/blob/master/src/RCF/class_fields.jl) ; PARI: bnrinit, rnfkummer, quadhilbert (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib NumberField.IdeleClassGroup ; lean-categories LeanCategories/Algebra/GlobalRayClassData.lean (moduli and the carrier of the ray class group without its group law) ; new the Artin map, its kernel and the correspondence with abelian extensions
needs: number-fields.class-group dedekind-domains.decomposition-groups
test: Hilbert class field of ℚ(√−5) is ℚ(√−5,i); not: ℚ(√−23) has a trivial Hilbert class field.
from: cap:number-fields.core-and-arithmetic ; Hecke ray_class_field

### number-fields.hilbert-symbol-global
kind: map
statement: a,b∈K^×: (a,b)_v=1 for almost all v; Π_v(a,b)_v=1. (a,b)_v for real v: −1 iff both negative. The quaternion algebra (a,b)_K splits iff all symbols are 1; every even set of non-complex places is the set of −1's for some (a,b). For given a and prescribed signs at finitely many places b exists when each sign is attainable for a and their product is 1.
as-functor: Symmetric bimultiplicative; the finite set {v:(a,b)_v=−1} has even size.
why: even: reciprocity
origin: native
compute: local symbols at primes dividing 2ab and real places
engines: Sage: hilbert_symbol, hilbert_conductor (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), hilbert_symbol_negative_at_S (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; Hecke: hilbert_symbol (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Hilbert.jl) ; PARI: nfhilbert, hilbert (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: lean-categories LeanCategories.Lattices.Valued.hilbertSymbol (the symbol over any field by isotropy of z²−ax²−by²), LeanCategories.Lattices.Valued.hilbertSymbol_real (real places) ; new product formula and existence with prescribed signs and the link with quaternion algebras
needs: complete-discretely-valued-fields.local-hilbert-symbol number-fields.places 070.quaternion-algebra
test: (−1,−1) over ℚ is −1 exactly at 2 and ∞; not: some a,b∈ℚ^× have −1 at exactly one place.
from: m:rings:hilbert_symbol_negative_at_S cap:number-fields.core-and-arithmetic

### number-fields.quadratic-and-cyclotomic
kind: constructor
statement: ℚ(√d), d≠0,1 squarefree: d_K=d if d≡1 mod 4, else 4d; p splits, is inert or ramifies as (d_K/p)=1,−1,0. ℚ(ζ_n)=ℚ[x]/Φ_n: degree φ(n), group (ℤ/n)^×, integers ℤ[ζ_n]; universal cyclotomic field ∪_nℚ(ζ_n)=ℚ^{ab}.
as-functor: n|m ⇒ ℚ(ζ_n)⊆ℚ(ζ_m); the union is a filtered colimit over divisibility; ζ_n is a compatible choice.
why: d squarefree for uniqueness; Kronecker–Weber is special to ℚ
origin: native
compute: arithmetic in ℚ[x]/Φ_n or a Zumbroich basis
engines: Hecke: quadratic_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/NfAbs.jl), cyclotomic_field (https://github.com/thofma/Hecke.jl/blob/master/src/RCF/cyclo.jl) ; GAP: CyclotomicField (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: quadgen, polcyclo (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: UniversalCyclotomicField (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/universal_cyclotomic_field.py)
formal: mathlib CyclotomicField ; IsCyclotomicExtension ; IsCyclotomicExtension.Rat.isIntegralClosure_adjoin_singleton
needs: number-fields.ring-of-integers polynomial-rings.cyclotomic integer-ring.kronecker-symbol
test: √5=ζ_5−ζ_5²−ζ_5³+ζ_5⁴; not: ℚ(2^{1/3}) lies in a cyclotomic field.
from: cap:number-fields.core-and-arithmetic ; Mathlib NumberTheory/Cyclotomic

### number-fields.heights
kind: map
statement: For x∈K: H(x)=Π_v max(1,|x|_v), h=log H, absolute height H^{1/n}; for a/b∈ℚ in lowest terms H=max(|a|,|b|). For polynomials or vectors: Π_v max_i|x_i|_v; local factors at finite and infinite places. H(x)=1 iff x=0 or a root of unity.
as-functor: Invariant under Gal and, for the absolute one, under field extension. Finitely many x with bounded degree and height (Northcott); enumeration of ℚ by height.
why: bounded degree for finiteness: roots of unity
origin: native
compute: from minimal polynomial (Mahler measure) or local factors
engines: Sage: global_height, local_height, local_height_arch (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), range_by_height (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py)
formal: mathlib Height.mulHeight₁, Height.logHeight₁, NumberField.finite_setOfPred_mulHeight₁_le (finitely many elements of a fixed field) ; new Northcott for bounded degree and H(x)=1 iff x is 0 or a root of unity
needs: number-fields.places 046.enumeration
test: H(−3/4)=4; rationals with H<3: 0,±1,±2,±1/2; not: H(xy)=H(x)H(y).
from: cap:rationals.enumeration-by-height m:rings:global_height m:rings:local_height m:rings:local_height_arch m:rings:range_by_height

### number-fields.totally-real-and-cm
kind: decision
statement: K is totally real if r_2=0, totally imaginary if r_1=0, CM if a totally imaginary quadratic extension of a totally real field K⁺. x is totally positive if σ(x)>0 for all real σ.
as-functor: For CM K, complex conjugation is one automorphism c of K commuting with all embeddings.
why: ℚ(2^{1/3}) is neither
origin: native
compute: signature and automorphisms
engines: Sage: is_totally_positive (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_element.pyx) ; Hecke: is_totally_real (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/Conjugates.jl), is_cm_field (https://github.com/thofma/Hecke.jl/blob/master/src/Map/NumberField.jl), is_totally_positive (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/ComplexEmbeddings/Generic.jl)
formal: mathlib NumberField.IsTotallyReal, NumberField.IsCMField, NumberField.IsCMField.complexConj
needs: number-fields.embeddings
test: ℚ(ζ_n), n≥3, is CM; not: 1+√2 is totally positive.
from: cap:number-fields.core-and-arithmetic ; Mathlib NumberTheory/NumberField/CMField

### number-fields.s-unit-equation
kind: constructor
statement: For finite S and a,b∈K^×: ax+by=1 has finitely many solutions x,y∈O_S^× (Siegel–Mahler). {(x,y): x+y=1} carries an action of S_3.
as-functor: Finite set functorial in (K,S) by inclusion.
why: finite S; for b=0 or without the unit condition there are infinitely many
origin: native
compute: Baker bounds, LLL reduction, sieving
engines: Sage: solve_S_unit_equation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/S_unit_solver.py) ; Hecke: sunit_group (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Integer.jl) ; PARI: thue (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Set.unit (the group O_S^×) ; new finiteness of the solutions
needs: dedekind-domains.s-integers-and-s-units
test: ℚ, S={2}: (2,−1),(−1,2),(1/2,1/2); not: x+y=1 has infinitely many solutions in S-units.
from: cap:number-fields.core-and-arithmetic ; Sage S_unit_solver

### number-fields.algebraic-dependency
kind: constructor
statement: Given an approximation z' of z∈ℂ or ℚ_p, |z−z'|<ε, degree bound n and height bound B: a nonzero f∈ℤ[x], deg f≤n, coefficients ≤B with |f(z')| small. If ε is below an explicit function of n and B, f is the only candidate up to factors, and z is a root if z is algebraic with these bounds.
as-functor: Partial inverse of (f,root)↦decimal expansion; not a function of z' without bounds.
why: without a bound every z' has some f
origin: native
compute: LLL or PSLQ on the powers of z'
engines: Sage: algebraic_dependency (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; PARI: algdep, lindep (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Nemo: lindep (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/Complex.jl) ; SymPy: nsimplify (https://github.com/sympy/sympy/blob/master/sympy/core/expr.py)
formal: new
needs: 023.algebraic-element
test: 1.41421356 with n=2 gives x²−2; not: a small value |f(z')| proves f(z)=0.
from: cap:algebraic-numbers.algebraic-dependency ; PARI algdep
