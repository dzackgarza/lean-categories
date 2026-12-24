# number-fields-with-generator: Number fields with a chosen primitive element
objects: (K,a), K=ℚ(a) a number field; equivalently a monic irreducible f∈ℚ[x], with K=ℚ[x]/(f), a=x̄. Relative version: (L/K,b)
morphisms: field morphisms φ:K→L; φ(a) is a root of f_a in L and is recorded as a polynomial in the generator of L. The generator is not required to be preserved
kind: chosen
paired-with: number-fields; functor number-fields-with-generator.forget-generator
equality: same f; ℚ[x]/(x²−2) and ℚ[x]/(x²−8) are different isomorphic objects
forgets-to: number-fields-with-generator.forget-generator number-fields-with-generator.defining-polynomial
parallel-routes: coordinates in the power basis 1,a,..,a^{n−1} and in an integral basis: change of basis matrix, number-fields-with-generator.power-basis.

### number-fields-with-generator.forget-generator
kind: functor
statement: (K,a)↦K; an equivalence of categories, since morphisms ignore a and every K has a primitive element.
as-functor: Fully faithful, surjective on objects; a section is a choice of a for each K.
why: surjectivity uses separability (char 0)
origin: native
compute: nothing to compute
engines: none
formal: new ; mathlib Field.exists_primitive_element (surjectivity on objects)
needs: 023.primitive-element number-fields.is-number-field
test: (ℚ(√2),√2) and (ℚ(√2),1+√2) have the same image; not: the category requires φ(a)=a'.
from: api:023-A06 leaf:023-r06 ; survey 4.1

### number-fields-with-generator.defining-polynomial
kind: constructor
statement: (K,a)↦minpoly(a), monic irreducible of degree [K:ℚ]; f↦(ℚ[x]/(f),x̄) is the inverse bijection. Relative towers K(b): polynomial over K; absolute polynomial of a+cb.
as-functor: Bijection: isomorphism classes of (K,a), isomorphisms preserving a ≅ monic irreducible polynomials in ℚ[x].
why: irreducible, checked by factoring
origin: native
compute: irreducibility; resultants for absolute polynomials
engines: Sage: absolute_polynomial, NumberField (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: number_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/NfAbs.jl), defining_polynomial (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/SimpleNumField/Field.jl), absolute_simple_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfRel/absolute_field.jl) ; PARI: nfinit, rnfequation (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: AlgebraicExtension (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib AdjoinRoot ; PowerBasis
needs: 023.simple-extension number-fields-with-generator.forget-generator
test: x⁴−10x²+1 defines ℚ(√2,√3); not: x²−4 defines a number field.
from: api:023-A06 leaf:023-r06 m:rings:defining_morphism m:rings:number_field m:rings:gen cap:number-fields.core-and-arithmetic

### number-fields-with-generator.power-basis
kind: map
statement: 1,a,…,a^{n−1} is a ℚ-basis: x=Σc_ia^i, coordinates by reduction mod f. For relative (L/K,b): basis b^j over K and a^ib^j over ℚ.
as-functor: To modules with basis over ℚ; natural only for morphisms with φ(a)=a'.
why: a basis of O_K over ℤ only if ℤ[a]=O_K
origin: native
compute: polynomial remainder
engines: Sage: power_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: basis (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl), coordinates (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgCyc.jl) ; PARI: nfalgtobasis, nfbasistoalg (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Basis (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib PowerBasis ; Algebra.adjoin.powerBasis
needs: number-fields-with-generator.defining-polynomial 054.basis 056.coordinates
test: In ℚ(2^{1/3}), a^{-1}=a²/2; not: 1,√5 is a ℤ-basis of the integers of ℚ(√5).
from: m:rings:power_basis m:rings:RingExtensionWithBasis m:rings:RingExtensionWithGen cap:number-fields.core-and-arithmetic cap:number-fields.degree-one-case

### number-fields-with-generator.element-arithmetic
kind: map
statement: x=g(a), deg g<n: sum, product mod f; x^{-1} by xgcd(g,f); equality is equality of coordinates.
as-functor: The isomorphism ℚ[x]/(f)≅K.
why: none
origin: derived 022.adjoin-root euclidean-domains-with-function.modular-inverse
compute: exact rational arithmetic; common denominators
engines: AbstractAlgebra: inv (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl) ; PARI: Mod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: AlgebraicExtension (https://docs.gap-system.org/doc/ref/chap0.html) ; Sage: minpoly (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_element.pyx)
formal: mathlib AdjoinRoot.instField, AdjoinRoot.powerBasis, AdjoinRoot.modByMonicHom (coordinates by remainders)
needs: number-fields-with-generator.power-basis euclidean-domains-with-function.modular-inverse
test: (1+√2)^{-1}=√2−1; not: equality of real approximations decides equality.
from: api:023-A06 leaf:023-r06 cap:number-fields.core-and-arithmetic

### number-fields-with-generator.isomorphism-and-inclusion
kind: decision
statement: Hom((K,a),(L,b))={g(b): f_a(g(b))=0}, each given by a polynomial g mod f_b. K≅L iff degrees agree and the set is non-empty. Composite fields correspond to factors of f_a over L.
as-functor: The Hom functor evaluated on objects; composition is substitution of polynomials.
why: the root in L is a choice when f_a has several roots
origin: native
compute: factor f_a over L, or LLL on complex roots
engines: Sage: embeddings (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; Hecke: is_isomorphic (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/ICM.jl), is_subfield (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/SimpleNumField/Field.jl) ; PARI: nfisisom, nfisincl, polcompositum (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib AlgHom.card ; new (algorithm)
needs: number-fields-with-generator.defining-polynomial 023.embeddings
test: x²−8 → x²−2: a↦2b; not: x³−2 and x³−3 define isomorphic fields.
from: api:023-A08 leaf:023-r08 cap:number-fields.core-and-arithmetic

### number-fields-with-generator.ordered-embedding-data
kind: constructor
statement: (K,a,σ) with σ:K→ℝ or ℂ given by an isolating interval or disc of a root of f; sign and comparison of σ(x) are decidable. K=ℚ(i): σ(i)=i and conjugation i↦−i.
as-functor: Slice of the category over ℂ; (K,a,σ)→ordered fields for real σ.
why: without σ the sign of √2 is undefined
origin: native
compute: refine the interval until 0 is excluded; zero test is algebraic
engines: Hecke: real_embeddings (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/ComplexEmbeddings/Generic.jl) ; Sage: complex_embedding (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py) ; PARI: polrootsreal (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new
needs: number-fields-with-generator.defining-polynomial 023.real-and-complex-fields
test: Under a↦+√2, a−1>0; not: a−1>0 for both embeddings.
from: api:023-A06 leaf:023-r06 api:023-A08 leaf:023-r08 m:rings:complex_embedding

### number-fields-with-generator.canonical-generator
kind: constructor
statement: Among generators a∈O_K choose one with small Σ|σ(a)|² (T_2-norm); the canonical polynomial is the least in a fixed total order among those of minimal T_2. It is an invariant of K up to isomorphism.
as-functor: A section of number-fields-with-generator.forget-generator on isomorphism classes.
why: ties are broken by the fixed order
origin: native
compute: LLL (fast, not canonical) or enumeration of short vectors (canonical)
engines: PARI: polredbest, polredabs (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Hecke: simplify (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/FactoredElemIntegers.jl) ; Sage: optimized_representation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py)
formal: new
needs: number-fields-with-generator.forget-generator number-fields.ring-of-integers
test: x²−8 reduces to x²−2; not: the polynomial from LLL reduction alone is an invariant of K.
from: cap:number-fields.core-and-arithmetic ; PARI polredabs
