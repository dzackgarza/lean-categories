# finite-fields: Finite fields
objects: fields with finitely many elements; |F|=q=p^n. Chosen presentations (F_p[x]/(f), or a chosen generator of F^×) are extra data of finite-fields.presentation and finite-fields.multiplicative-generator
morphisms: field morphisms; Hom(F_{p^m},F_{p^n}) has m elements if m|n, otherwise it is empty
kind: existence
paired-with: the presentations in finite-fields.presentation, the standard ones in finite-fields.conway-polynomials
equality: F≅F' iff |F|=|F'|; the isomorphism is not unique for n>1 (n of them)
forgets-to: finite-fields.to-fields finite-fields.to-finite-sets
parallel-routes: F→(F,+)≅(ℤ/p)^n and F→F^×≅ℤ/(q−1): two functors, no 2-cell; as sets F^×⊔{0}=F.

### finite-fields.existence-and-uniqueness
kind: theorem
statement: For each prime power q there is a field with q elements, the splitting field of x^q−x over F_p, unique up to isomorphism. No others.
as-functor: Isomorphism classes ↔ prime powers; Aut(F_{p^n})=ℤ/n, so the category is not equivalent to the poset of divisibility.
why: prime power: a field of order 6 would have two characteristics
origin: native
compute: q=p^n test, irreducible polynomial of degree n
engines: Sage: FiniteFieldFactory (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_constructor.py) ; Nemo: finite_field (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fq_default.jl) ; GAP: GaloisField (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: ffgen (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Macaulay2: GF (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; SymPy: FiniteField (https://github.com/sympy/sympy/blob/master/sympy/polys/domains/finitefield.py)
formal: mathlib GaloisField, GaloisField.card, FiniteField.ringEquivOfCardEq, FiniteField.isPrimePow_card
needs: 023.splitting-field 023.is-field integer-ring.is-prime
test: |F_8|=8 and 1+1=0 in it; not: ℤ/8 is F_8.
from: cat:finite_fields:FiniteFields op:finite_fields:FiniteFields.extra_super_categories cap:finite-rings.finite-field-realizations

### finite-fields.to-fields
kind: functor
statement: Full inclusion. Subfields of F_{p^n} ↔ divisors m of n; F_{p^m}∩F_{p^n}=F_{p^{gcd}}, composite F_{p^{lcm}} in F̄_p.
as-functor: Filtered colimit over divisibility with compatible embeddings: F̄_p.
why: none
origin: native
compute: nothing to compute
engines: none
formal: mathlib GaloisField ; new for the lattice of subfields
needs: finite-fields.existence-and-uniqueness 023.subfield-lattice
test: F_4⊄F_8; not: F_4⊂F_8 because 4|8.
from: op:finite_fields:FiniteFields.extra_super_categories op:finite_fields:FiniteFields.ParentMethods.is_perfect

### finite-fields.to-finite-sets
kind: functor
statement: F↦U(F) finite with q elements; an F_p-basis b_1..b_n gives F≅F_p^n and an enumeration in mixed radix.
as-functor: Functor to finite sets; an enumeration needs the chosen basis.
why: the enumeration depends on the generator chosen
origin: native
compute: digits of 0..q−1 in base p
engines: Sage: FiniteFieldFactory (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_constructor.py), cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_base.pyx) ; GAP: Elements (https://docs.gap-system.org/doc/ref/chap0.html) ; Nemo: order (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fq_default.jl)
formal: mathlib FiniteField.card, Module.Basis.equivFun, Module.card_eq_pow_finrank ; new for the enumeration in mixed radix
needs: 088.forget-to-sets 046.product-traversal finite-fields.presentation
test: F_9 has 9 elements; not: an enumeration compatible with + and with 0..8 exists.
from: m:rings:cardinality m:rings:is_finite cap:finite-rings.finite-field-realizations

### finite-fields.presentation
kind: constructor
statement: F_p[x]/(f), f monic irreducible of degree n; number of such f: (1/n)Σ_{d|n}μ(d)p^{n/d}. Elements: polynomials of degree <n; or powers g^i with discrete log tables; or normal basis.
as-functor: Essentially surjective functor from (p,f) with root-valued morphisms.
why: irreducible, tested by gcd(x^{p^{n/ℓ}}−x,f)=1 for primes ℓ|n and f|x^{p^n}−x
origin: native
compute: random f is irreducible with probability about 1/n
engines: Sage: irreducible_element (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_ring.py), modulus (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_quotient_ring.py) ; AbstractAlgebra: modulus (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl), defining_polynomial (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/FunctionField.jl) ; PARI: ffinit, polisirreducible (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: GaloisField (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib AdjoinRoot ; new (count)
needs: 023.simple-extension finite-fields.existence-and-uniqueness
test: x²+x+1 over F2, x²+1 over F3; not: x²+1 is irreducible over F_5.
from: cap:finite-rings.finite-field-realizations m:rings:irreducible_element m:rings:PolynomialRing_dense_finite_field

### finite-fields.frobenius
kind: map
statement: φ:x↦x^p is an automorphism of order n=[F:F_p]; Gal(F_{q^m}/F_q)=⟨x↦x^q⟩≅ℤ/m; fixed field of φ^d is F_{p^{gcd(d,n)}}.
as-functor: Natural endomorphism of the identity functor of finite fields of characteristic p; it generates all automorphisms.
why: finite: on F_p(t) it is not surjective
origin: derived 022.frobenius
compute: matrix of φ, or table in a normal basis
engines: Sage: frobenius_endomorphism (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_base.pyx) ; Hecke: frobenius (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/neq.jl) ; Nemo: frobenius (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fq.jl) ; PARI: fffrobenius (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: FrobeniusAutomorphism (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib FiniteField.frobeniusAlgEquiv ; FiniteField.bijective_frobeniusAlgHom_pow
needs: 022.frobenius 023.normal-and-galois finite-fields.existence-and-uniqueness
test: On F_4, φ swaps the roots of x²+x+1; not: x↦x² is a field morphism of F_9.
from: cap:finite-rings.extensions-and-homomorphisms cap:finite-rings.finite-field-realizations m:rings:automorphisms

### finite-fields.normal-basis
kind: constructor
statement: α∈F_{q^n} is normal over F_q if its conjugates α,α^q,…,α^{q^{n−1}} form an F_q-basis; equivalently Σ_iα^{q^i}X^{n−1−i} is coprime to X^n−1 in F_{q^n}[X]. Normal elements exist: F_{q^n}≅F_q[ℤ/n] as modules over the group ring of the Galois group, and the normal elements are the images of 1, a torsor under F_q[ℤ/n]^×. Coordinates in such a basis turn x↦x^q into a cyclic shift.
as-functor: The set of normal elements is preserved by F_q-isomorphisms; the trace to an intermediate field maps normal elements onto normal elements. No natural choice exists.
why: truth: an element of trace 0 is never normal (Σ of its conjugates vanishes)
origin: native
compute: random α with a rank or gcd test; deterministically from the rational canonical form of Frobenius
engines: GAP: NormalBase (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsGalois.normalBasis, IsGalois.normalBasis_apply (existence) ; new for the coprimality criterion and the torsor of normal elements
needs: finite-fields.frobenius finite-fields.trace-norm-and-duality 023.normal-and-galois
test: ω∈F_4 is normal over F_2, and F_8 has |F_2[ℤ/3]^×|=3 normal elements; not: every generator of F_8^× is normal (a root of x³+x+1 has trace 0).
from: Mathlib FieldTheory/Galois/NormalBasis.lean ; GAP NormalBase

### finite-fields.embeddings-and-lattice
kind: constructor
statement: For m|n an embedding F_{p^m}→F_{p^n} is a choice of root of the defining polynomial, unique up to Frobenius. A compatible system for all divisors exists; F̄_p is its union. Sections: x∈ image iff x^{p^m}=x.
as-functor: Diagram (ℕ,|)→FiniteFields_p; its choice is a lift of the poset to the category.
why: compatibility needs choices: independent roots do not commute
origin: native
compute: root finding or linear algebra (Allombert); Conway polynomials; lazy tower construction
engines: Sage: algebraic_closure, embeddings (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_base.pyx), an_embedding (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_base.pyx) ; Hecke: embed (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/FiniteField.jl) ; PARI: ffembed, ffextend, ffinvmap (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib FiniteField.nonempty_algHom_iff_finrank_dvd, FiniteField.card_algHom_of_finrank_dvd, FiniteField.exists_forall_apply_eq_pow, AlgebraicClosure ; new for the compatible system and F̄_p as its union
needs: finite-fields.frobenius 023.embeddings 023.algebraic-closure
test: F_4→F_16 has 2 embeddings; not: any triangle of chosen embeddings F_4→F_16→F_256 commutes.
from: cap:finite-rings.extensions-and-homomorphisms

### finite-fields.conway-polynomials
kind: constructor
statement: C_{p,n}: the least (for a fixed order on polynomials) monic primitive polynomial of degree n with C_{p,m}(x^{(p^n−1)/(p^m−1)})≡0 mod C_{p,n} for all m|n. It gives standard generators and compatible embeddings.
as-functor: A section of finite-fields.presentation, compatible with divisibility.
why: the order on polynomials is a convention; existence of a compatible primitive polynomial is a lemma
origin: native
compute: exponential search; tables; pseudo-Conway polynomials drop minimality
engines: Sage: conway_polynomial, exists_conway_polynomial (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/conway_polynomials.py) ; GAP: ConwayPolynomial (https://docs.gap-system.org/doc/ref/chap0.html) ; Nemo: finite_field (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fq_default.jl)
formal: new
needs: finite-fields.presentation finite-fields.multiplicative-generator
test: C_{2,4}=x⁴+x+1, C_{3,2}=x²+2x+2; not: x²+1 is C_{3,2} (its root has order 4).
from: cap:finite-rings.extensions-and-homomorphisms

### finite-fields.multiplicative-generator
kind: constructor
statement: F^× is cyclic of order q−1; φ(q−1) generators; x is one iff x^{(q−1)/ℓ}≠1 for all primes ℓ|q−1. ord(x)|q−1.
as-functor: The set of generators is a torsor under (ℤ/(q−1))^×, no natural choice.
why: finite subgroup of the units of a domain: (ℤ/8)^× is not cyclic
origin: native
compute: factor q−1; random trial
engines: Sage: multiplicative_generator (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/finite_field_base.pyx), multiplicative_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/element_base.pyx) ; Hecke: primitive_element (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; PARI: znprimroot, ffprimroot, fforder (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: PrimitiveRoot, Order, Z (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsCyclic ; isCyclic_of_injective_ringHom (instance: Rˣ is cyclic for a domain R with Finite Rˣ)
needs: finite-fields.existence-and-uniqueness unique-factorization-domains.factorisation
test: 3 generates F_7^×; not: 2 generates F_7^× (order 3).
from: cap:finite-rings.finite-field-realizations cap:modular.multiplicative-order

### finite-fields.discrete-logarithm
kind: map
statement: For g a generator: log_g:F^×≅ℤ/(q−1), inverse i↦g^i; for other bases a solution x of g^x=h exists iff ord(h)|ord(g).
as-functor: Isomorphism depending on g; log_{g'}=log_g·(log_gg')^{-1}.
why: h≠0; base not a generator: partial
origin: native
compute: Pohlig–Hellman, baby-step giant-step, ρ, index calculus; no polynomial-time algorithm known
engines: Sage: discrete_log (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/generic.py) ; Hecke: disc_log (https://github.com/thofma/Hecke.jl/blob/master/src/EllCrv/Finite.jl) ; PARI: znlog, fflog (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: LogFFE (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: discrete_log (https://github.com/sympy/sympy/blob/master/sympy/ntheory/residue_ntheory.py)
formal: mathlib zmodMulEquivOfGenerator (ℤ/n≅G for a generator g; log_g is the inverse) ; new for solvability of g^x=h for other bases
needs: finite-fields.multiplicative-generator
test: log_3(6)=3 in F_7; not: log_2(3) exists in F_7.
from: cap:finite-rings.finite-field-realizations

### finite-fields.trace-norm-and-duality
kind: map
statement: Tr(x)=Σx^{q^i}, N(x)=x^{(q^m−1)/(q−1)} for F_{q^m}/F_q, both surjective. (x,y)↦Tr(xy) is non-degenerate; dual bases. Hilbert 90: Tr x=0 iff x=y^q−y; N x=1 iff x=y^{q−1}. Additive characters: x↦ζ^{Tr(ax)}.
as-functor: Transitive; norm F_{q^m}^×→F_q^× is a surjective morphism of cyclic groups.
why: finite for the surjectivity of N: ℂ→ℝ
origin: native
compute: Frobenius powers
engines: Sage: trace (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/element_base.pyx), norm (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Hecke: tr, norm (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl) ; PARI: trace, norm (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Trace, Norm (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib FiniteField.algebraMap_trace_eq_sum_pow, FiniteField.algebraMap_norm_eq_pow, Algebra.trace_surjective, FiniteField.norm_surjective, traceForm_nondegenerate, groupCohomology.exists_div_of_norm_eq_one (Hilbert 90 for the norm), AddChar.FiniteField.primitiveChar ; new for the additive form of Hilbert 90
needs: 022.trace-norm finite-fields.frobenius
test: F_4/F2: Tr(ω)=1, N(ω)=1; not: Tr(xy)=Tr(x)Tr(y).
from: cap:finite-rings.finite-field-realizations ; Mathlib FieldTheory/Finite/Trace

### finite-fields.squares-and-powers
kind: decision
statement: q odd: x≠0 is a square iff x^{(q−1)/2}=1; (q−1)/2 squares; a nonsquare exists. q even: every element has a unique square root x^{q/2}. m-th powers: index gcd(m,q−1).
as-functor: χ:F^×→{±1} quadratic character for q odd.
why: q odd for a nonsquare
origin: native
compute: Tonelli–Shanks, Cipolla; a nonsquare by search, polynomial under GRH
engines: Sage: quadratic_nonresidue (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/integer_mod_ring.py), is_square, nth_root (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/element_base.pyx) ; Nemo: is_square_with_sqrt (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fq.jl) ; PARI: issquare, sqrtn (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib FiniteField.isSquare_iff ; quadraticChar ; FiniteField.exists_nonsquare
needs: 023.square-classes finite-fields.multiplicative-generator
test: Nonsquares in F_7: 3,5,6; not: F_8 has a nonsquare.
from: op:finite_fields:FiniteFields.ParentMethods.quadratic_nonresidue ; Mathlib NumberTheory/LegendreSymbol/QuadraticChar

### finite-fields.functions-and-point-counts
kind: theorem
statement: Every map F^n→F is given by a unique polynomial of degree <q in each variable. Chevalley–Warning: f of degree <n variables: |V(f)|≡0 mod p. Σ_{x∈F}x^i=−1 if (q−1)|i, i>0; else 0.
as-functor: F[x_1..x_n]/(x_i^q−x_i)≅Map(F^n,F).
why: finite; degree<n: norm forms have only the zero solution with degree=n
origin: native
compute: interpolation
engines: none
formal: mathlib char_dvd_card_solutions ; MvPolynomial.map_restrict_dom_evalₗ
needs: finite-fields.existence-and-uniqueness 022.evaluation
test: x²+y²+z²=0 has q² solutions for q odd; not: x²+y²=0 has a nonzero solution over F_3.
from: Mathlib FieldTheory/ChevalleyWarning ; FieldTheory/Finite/Polynomial

### finite-fields.gauss-and-jacobi-sums
kind: map
statement: χ:F^×→A^× a multiplicative character, extended by χ(0)=0, ψ:F→A^× an additive character, A a domain: g(χ,ψ)=Σ_xχ(x)ψ(x). For χ≠1, ψ≠1: g(χ,ψ)g(χ̄,ψ)=χ(−1)q; for A=ℂ hence |g|=√q. J(χ,λ)=Σ_xχ(x)λ(1−x), equal to g(χ)g(λ)/g(χλ) when χ,λ,χλ≠1 and g(χλ) is invertible.
as-functor: g(χ,ψ_a)=χ̄(a)g(χ,ψ) for a∈F^×, ψ_a(x)=ψ(ax); g(χ^p,ψ)=g(χ,ψ) for ψ=ζ^{Tr}.
why: ψ nontrivial: g(χ,1)=0 for χ≠1
origin: native
compute: direct sum over F; Stickelberger; p-adic Gamma function (Gross–Koblitz)
engines: Sage: gauss_sum (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), gauss_sum (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/misc.py)
formal: mathlib gaussSum ; jacobiSum ; gaussSum_mul_gaussSum_eq_card
needs: finite-fields.trace-norm-and-duality 020.is-domain
test: quadratic χ on F_5: g=√5; on F_3: g=i√3; not: g(χ) is always real.
from: cap:number-theory.gauss-sum ; Mathlib NumberTheory/GaussSum
