# complete-discretely-valued-fields: Complete discretely valued fields
objects: (K,v) discretely valued and complete for |x|=c^{−v(x)}; ring of integers O, uniformiser π, residue field κ
morphisms: valued field morphisms (continuous); e=ramification index of the extension
kind: chosen
paired-with: 023-fields by forgetting v; v is unique among discrete complete valuations on K, so the forgetful functor is injective on objects for fixed K
equality: valued fields; elements are known to finite precision x+π^nO, equality of exact elements is undecidable in general
forgets-to: complete-discretely-valued-fields.to-discretely-valued complete-discretely-valued-fields.integer-ring
parallel-routes: K from O by Frac, O from K by v≥0: an equivalence with complete discrete valuation rings, cells complete-discretely-valued-fields.integer-ring.

### complete-discretely-valued-fields.is-complete
kind: decision
statement: K is complete if every Cauchy sequence converges, iff O→lim O/π^nO is an isomorphism.
as-functor: Reflective in discretely valued fields with continuous embeddings: every morphism K→L to a complete L factors uniquely through K→K̂; v extends with the same Γ and κ.
why: ℚ with v_p, p odd, is not complete: the partial sums of the binomial series of √(1−4p) are integers and a Cauchy sequence, while 1−4p<0 has no square root in ℚ
origin: native
compute: exact on dense subfields, finite precision on K̂
engines: Sage: completion (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; Hecke: completion (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/Completions.jl)
formal: mathlib CompleteSpace ; IsDedekindDomain.HeightOneSpectrum.adicCompletion
needs: valued-fields.discrete 022.completion
test: ℚ_p, k((x)) are complete; not: k(x) with ord_x is complete.
from: cat:complete_discrete_valuation:CompleteDiscreteValuationFields cat:complete_discrete_valuation:CompleteDiscreteValuationRings op:complete_discrete_valuation:CompleteDiscreteValuationFields.super_categories op:complete_discrete_valuation:CompleteDiscreteValuationRings.super_categories

### complete-discretely-valued-fields.to-discretely-valued
kind: functor
statement: Full inclusion (all continuous embeddings) into discretely valued fields, with left adjoint the completion.
as-functor: Inclusion with unit K→K̂, dense image.
why: morphisms of discretely valued fields extend to completions by continuity
origin: native
compute: nothing to compute
engines: none
formal: mathlib Valuation.Completion (the completion as an object) ; new for the category, the inclusion and the adjunction
needs: complete-discretely-valued-fields.is-complete valued-fields.discrete
test: Completion of (ℚ,v_p) is ℚ_p; not: ℚ_p has a discrete complete valuation other than v_p up to scale.
from: op:complete_discrete_valuation:CompleteDiscreteValuationFields.super_categories

### complete-discretely-valued-fields.integer-ring
kind: functor
statement: O={v≥0}, complete DVR; K=O[1/π]; x=a/π^k with a∈O: numerator x·π^{k}, denominator π^{k}, k=max(0,−v(x)).
as-functor: Equivalence between these fields and complete discrete valuation rings with injective local morphisms.
why: numerator and denominator depend on π
origin: native
compute: shift of digits
engines: Sage: numerator, denominator (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/complete_discrete_valuation.py) ; Hecke: maximal_order (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/Ring.jl)
formal: mathlib Valued.integer, PadicInt.isFractionRing (only the p-adic case of K=Frac O) ; new for numerator and denominator with powers of a uniformiser
needs: complete-discretely-valued-fields.is-complete discrete-valuation-rings.fraction-valued-field discrete-valuation-rings.uniformizer
test: 3/p²: numerator 3, denominator p²; not: denominator(1/2)=2 in ℚ_3.
from: op:complete_discrete_valuation:CompleteDiscreteValuationFields.ElementMethods.denominator op:complete_discrete_valuation:CompleteDiscreteValuationFields.ElementMethods.numerator op:complete_discrete_valuation:CompleteDiscreteValuationRings.ElementMethods.denominator op:complete_discrete_valuation:CompleteDiscreteValuationRings.ElementMethods.numerator

### complete-discretely-valued-fields.p-adic-numbers
kind: constructor
statement: ℤ_p=lim ℤ/p^n, ℚ_p=ℤ_p[1/p]. Finite extensions K/ℚ_p: K_0=unramified part W(κ)[1/p], K=K_0[π]/(E), E Eisenstein; only finitely many K of given degree inside Q̄_p.
as-functor: Objects for each prime; ℚ_p has only the identity as field endomorphism. No morphism ℚ_p→ℚ_q for p≠q.
why: p prime: lim ℤ/10^n≅ℤ_2×ℤ_5 has zero-divisors
origin: native
compute: relative precision p^v(u+O(p^r)), absolute, fixed modulus, floating, lattice precision
engines: Sage: Qp_class, Zp_class (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/factory.py) ; Nemo: PadicField (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/FlintTypes.jl) ; GAP: PurePadicNumberFamily (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: O (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Padic, PadicInt, PadicInt.toZModPow, PadicInt.lift (universal property of the limit), PadicInt.isFractionRing ; new for the structure of finite extensions (unramified part, Eisenstein equation, finitely many of given degree)
needs: complete-discretely-valued-fields.is-complete integer-ring.integers
test: −1=Σ(p−1)p^n in ℤ_p; not: ℚ_2≅ℚ_3.
from: cap:padics.arithmetic

### complete-discretely-valued-fields.precision-models
kind: constructor
statement: An element with precision is a ball a+π^nO. Balls add and multiply by a+b: min(n,m); ab: min(v(a)+m,v(b)+n,n+m); x^{-1}: n−2v(x) for v(x)<n. For f strictly differentiable at a with f'(a) surjective, the image of a+H is f(a)+f'(a)H for all sufficiently small lattices H of bounded eccentricity (precision lemma).
as-functor: K→Balls, a↦{a} is injective; Balls is no ring: a−a=O(π^n), not 0.
why: v(x)<n for the inverse: O(p^n) contains 0; f'(a) surjective: x↦x² at 0 maps O(p^n) onto squares, not onto {0}
origin: native
compute: track n, or a lattice for vectors
engines: Sage: precision_absolute, precision_relative, lift_to_precision (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/laurent_series_ring_element.pyx), add_bigoh (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/laurent_series_ring_element.pyx) ; Hecke: precision (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/Elem.jl) ; PARI: padicprec (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new
needs: complete-discretely-valued-fields.is-complete valued-fields.valuation
test: (p+O(p²))²=p²+O(p³); not: raising the displayed precision of an element adds information.
from: cap:padics.arithmetic op:complete_discrete_valuation:CompleteDiscreteValuationRings.ElementMethods.lift_to_precision

### complete-discretely-valued-fields.valuation-of-inexact
kind: map
statement: v(x) for exact x; for a ball a+π^nO: v(a) if v(a)<n, otherwise only v≥n is known.
as-functor: Partial map Balls→ℤ∪{∞}; agrees with v on K.
why: O(π^n) contains elements of every valuation ≥n
origin: derived valued-fields.valuation complete-discretely-valued-fields.precision-models
compute: least nonzero digit
engines: Sage: valuation (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/complete_discrete_valuation.py) ; Nemo: valuation (https://github.com/Nemocas/Nemo.jl/blob/master/src/HeckeMoreStuff.jl) ; PARI: valuation (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Padic.valuation, PadicInt.valuation (exact elements of ℚ_p and ℤ_p only) ; new for balls and general K
needs: complete-discretely-valued-fields.precision-models
test: v(9+O(3^5))=2; not: v(O(3^5))=5 as an exact value.
from: op:complete_discrete_valuation:CompleteDiscreteValuationFields.ElementMethods.valuation op:complete_discrete_valuation:CompleteDiscreteValuationRings.ElementMethods.valuation

### complete-discretely-valued-fields.digit-expansion
kind: comparison
statement: For a set T⊂O of representatives of κ with 0∈T: each x∈K is uniquely Σ_{n≥v}t_nπ^n, t_n∈T. T={0..p−1}, balanced, or Teichmüller ω(κ), the unique multiplicative section for κ perfect of characteristic p.
as-functor: Bijection of sets K≅{digit sequences finite to the left}; addition has carries: not additive for ℚ_p; for K=k((x)), T=k it is an isomorphism of groups.
why: 0∈T for finite expansions of 0
origin: native
compute: divide by π repeatedly; ω(a)=lim ã^{q^n} for κ=F_q
engines: Sage: teichmuller (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/generic_nodes.py), expansion (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/padic_ZZ_pX_CA_element.pyx) ; Hecke: teichmuller (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/neq.jl) ; PARI: teichmuller (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib PadicInt.appr ; WittVector.teichmuller
needs: complete-discretely-valued-fields.is-complete discrete-valuation-rings.uniformizer
test: 1/2 in ℤ_3=…1112; not: ω(a+b)=ω(a)+ω(b).
from: cap:padics.arithmetic ; Mathlib NumberTheory/Padics/RingHoms

### complete-discretely-valued-fields.hensel-lifting
kind: theorem
statement: f∈O[x], a_0∈O with v(f(a_0))>2v(f'(a_0)): unique root a with v(a−a_0)>v(f'(a_0)). Factorisations f̄=ḡh̄ with ḡ,h̄ coprime lift to f=gh, deg g=deg ḡ. Newton a←a−f/f' doubles precision.
as-functor: O is Henselian: finite unramified extensions ↔ extensions of κ.
why: x²−5 in ℤ_2: a_0=1: v(f)=2, v(f')=1, 2>2 fails and there is no root
origin: native
compute: quadratic lifting
engines: Sage: hensel_lift (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element_generic.py) ; Hecke: hensel_lift (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Poly.jl) ; PARI: polhensellift, polrootspadic, factorpadic (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib hensels_lemma ; IsAdicComplete.henselianRing
needs: complete-discretely-valued-fields.is-complete local-rings.henselian
test: √−1∈ℤ_5; x²−17 has a root in ℤ_2; not: √5∈ℤ_2.
from: cap:padics.arithmetic ; Mathlib NumberTheory/Padics/Hensel

### complete-discretely-valued-fields.unit-filtration
kind: constructor
statement: K^×=π^ℤ×ω(κ^×)×U_1 (κ finite), U_n=1+π^nO; U_n/U_{n+1}≅κ for n≥1. For char K=0, char κ=p, e=v(p): log:U_n≅π^nO for n>e/(p−1), inverse exp. K^×/(K^×)^m finite for κ finite and m∈K^×.
as-functor: Decreasing filtration of the functor K↦K^×; splitting depends on π.
why: n>e/(p−1): in ℚ_2, log(−1)=0
origin: native
compute: series to given precision; discrete logarithm in κ^×
engines: Sage: log, exp (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/padic_generic_element.pyx), unit_part (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/lattice_precision.py) ; Hecke: log, exp (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/Elem.jl), unit_group (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/neq.jl) ; PARI: log, exp (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new
needs: complete-discretely-valued-fields.digit-expansion 023.square-classes power-series-rings.exponential-and-logarithm
test: ℚ_p^×/squares has 4 elements for p odd and 8 for p=2; not: log is injective on ℤ_2^×.
from: cap:padics.arithmetic

### complete-discretely-valued-fields.extensions-and-ramification
kind: theorem
statement: Every finite L/K has a unique extension of v, O_L free of rank n=ef over O_K (also for L/K inseparable); K⊂K_ur⊂K_tame⊂L for κ_L/κ separable. Unramified extensions of degree f exist and are unique for κ finite, cyclic with Frobenius generator. Krasner, a separable over K: b closer to a than its conjugates ⇒ K(a)⊆K(b).
as-functor: Unramified extensions ≃ separable extensions of κ.
why: complete, or Henselian; complete also for n=ef: over a non-complete discrete valuation ring O_L need not be finite for L/K inseparable; κ finite for uniqueness of degree f
origin: native
compute: Montes/OM factorisation, resolvents
engines: Sage: extension (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/padic_generic.py) ; Hecke: unramified_extension, eisenstein_extension (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/LocalField.jl), ramification_index (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/LocalField.jl) ; PARI: padicfields (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib spectralNorm_unique (uniqueness of the extended norm on algebraic extensions), IsKrasner.krasner, IsKrasner.of_completeSpace (Krasner's lemma) ; new for O_L free of rank ef and the tower of unramified and tame extensions
needs: complete-discretely-valued-fields.is-complete valued-fields.extension-of-valuations valued-fields.newton-polygon
test: ℚ_p(ζ_p) is totally ramified of degree p−1; not: ℚ_2 has only 3 quadratic extensions (it has 7).
from: cap:padics.arithmetic ; Mathlib Analysis/Normed/Unbundled/SpectralNorm

### complete-discretely-valued-fields.local-field
kind: decision
statement: K complete for a discrete valuation, integer ring O_K, residue field κ. Equivalent: κ is finite; O_K is compact; K is locally compact; K is a finite extension of ℚ_p, or K≅𝔽_q((t)). Such K are the nonarchimedean local fields. The nondiscrete locally compact Hausdorff fields are these fields together with ℝ and ℂ, the archimedean local fields.
as-functor: a full subcategory, closed under finite extensions.
why: κ finite: for infinite κ the cosets of the maximal ideal are an infinite partition of O_K into open sets, so O_K is not compact.
origin: derived complete-discretely-valued-fields.integer-ring 082.is-compact
compute: decide whether the residue field is finite; read characteristic, e and f
engines: none
formal: mathlib IsNonarchimedeanLocalField, Valued.integer.compactSpace_iff_completeSpace_and_isDiscreteValuationRing_and_finite_residueField, Valued.integer.properSpace_iff_completeSpace_and_isDiscreteValuationRing_integer_and_finite_residueField ; new for the classification as finite extensions of ℚ_p or Laurent series fields and the archimedean case
needs: complete-discretely-valued-fields.integer-ring complete-discretely-valued-fields.extensions-and-ramification 082.is-compact 082.local-properties
test: ℚ_5(√5) and 𝔽_4((t)) are local fields. not: ℂ((t)) is a local field.
from: ; lean-categories #102

### complete-discretely-valued-fields.extensions-of-given-degree
kind: method
statement: K a nonarchimedean local field with a fixed algebraic closure K̄, n≥1. If n is invertible in K, the set of subfields L⊆K̄ with [L:K]=n is finite; this covers every n in characteristic 0. If K has characteristic p and p divides n, the set is infinite. For characteristic of K not 2, the quadratic extensions correspond to the nontrivial classes of K^×/K^{×2}. The compositum of the unramified extensions of degrees f and g is the unramified extension of degree lcm(f,g).
as-functor: natural for isomorphisms of pairs (K,K̄).
why: finite residue field: a field complete for a discrete valuation with residue field ℚ has infinitely many unramified quadratic extensions; n invertible in K: 𝔽_2((t)) has infinitely many separable quadratic extensions.
origin: derived complete-discretely-valued-fields.extensions-and-ramification
compute: n invertible in K: for each unramified part, Eisenstein polynomials up to the precision given by Krasner's lemma, then equality of subfields by root finding
engines: PARI: padicfields (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new from IsNonarchimedeanLocalField and IsKrasner.krasner
needs: complete-discretely-valued-fields.local-field complete-discretely-valued-fields.extensions-and-ramification 023.square-classes
test: ℚ_p has 3 quadratic extensions for odd p and 7 for p=2. not: 𝔽_2((t)) has finitely many quadratic extensions.
from: ; lean-categories #102

### complete-discretely-valued-fields.local-hilbert-symbol
kind: map
statement: For char K≠2: (a,b)=1 if ax²+by²=z² has a nonzero solution, −1 otherwise. Symmetric; for κ finite bimultiplicative on K^×/squares and non-degenerate; (a,1−a)=1 for a≠1; (a,−a)=1. For ℚ_p, p odd, v=v(a), w=v(b): (−1)^{vw(p−1)/2}(a'/p)^w(b'/p)^v.
as-functor: Symmetric bilinear form on the F2-space K^×/(K^×)².
why: κ finite: for κ=ℂ every symbol is 1 while K^×/squares has order 2, and bimultiplicativity fails for general K, e.g. over ℚ, where it is replaced by the quaternion class
origin: native
compute: formula; p=2 uses residues mod 8; larger K by norm tests
engines: Sage: hilbert_symbol (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Hecke: hilbert_symbol (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Hilbert.jl) ; PARI: hilbert, nfhilbert (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: lean-categories LeanCategories/Lattices/Valued/Hasse.lean:28 (the symbol over any field, value 0 for a zero entry, symmetric, trivial on (a,−a) and (a,1−a), square classes) ; lean-categories LeanCategories/Lattices/Valued/PadicMixedSymbol.lean:310 (closed formula over ℚ_p, p odd, with bilinearity) ; lean-categories LeanCategories/Lattices/Valued/DyadicSymbol.lean (the case p=2) ; new for bimultiplicativity over other local fields and for non-degeneracy
needs: complete-discretely-valued-fields.unit-filtration integer-ring.legendre-symbol
test: (−1,−1)_2=−1, (2,5)_5=−1; not: (a,b)_p=(ab/p).
from: m:rings:hilbert_symbol_negative_at_S ; Serre, A Course in Arithmetic ch. III

### complete-discretely-valued-fields.quadratic-defect
kind: map
statement: For a∈K^×, char K≠2, κ finite: d(a) is the smallest ideal bO, b∈K, with a∈K²+b; d(a)=0 iff a is a square. For a unit a and residue characteristic 2: d(a)=0, 4O, or π^{2k+1}O strictly between 4O and O. For a unit and odd residue characteristic: 0 or O.
as-functor: Map from square classes with v to ideals: d(c²a)=c²d(a).
why: char≠2
origin: native
compute: lift square roots digit by digit
engines: Sage: quadratic_defect (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; Hecke: quadratic_defect (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/Hilbert.jl)
formal: new
needs: complete-discretely-valued-fields.unit-filtration
test: ℚ_2: d(5)=4ℤ_2, d(3)=2ℤ_2, d(17)=0; not: d(a)=d(b) implies a and b are in the same square class.
from: m:rings:quadratic_defect ; O'Meara §63

### complete-discretely-valued-fields.galois-and-local-class-field
kind: theorem
statement: κ finite: abelian extensions L/K of finite degree ↔ open subgroups N_{L/K}L^× of finite index in K^×, with K^×/N L^×≅Gal(L/K). Unramified L: norm group {v∈fℤ}; Artin map sends π to Frobenius.
as-functor: K^×→Gal(K^{ab}/K), natural for norms and inclusions, with dense image.
why: abelian and κ finite: for S_3-extensions the norm group only sees the abelian part
origin: native
compute: ray class groups; Lubin–Tate polynomials
engines: Hecke: norm_group (https://github.com/thofma/Hecke.jl/blob/master/src/RCF/conductor.jl) ; PARI: bnrconductor (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new
needs: complete-discretely-valued-fields.unit-filtration complete-discretely-valued-fields.extensions-and-ramification 023.galois-correspondence
test: ℚ_p has p+1 abelian extensions of degree p for p odd; not: every open subgroup is the norm group of an unramified extension.
from: cap:padics.arithmetic ; Hecke norm_group

### complete-discretely-valued-fields.recursive-elements
kind: universal
statement: O complete discrete valuation ring with uniformizer π and residue field κ, T ⊂ O representatives of κ. An element of O is the same as its digit sequence (t_n) ∈ T^ℕ. Let φ: O^m → O^m satisfy φ(x) ≡ φ(y) mod π^{n+1} whenever x ≡ y mod π^n, for all n ≥ 0. Then φ has exactly one fixed point x, and digit n of φ(z) depends only on the digits of z before place n, so the digits of x are obtained one after the other from the equation x = φ(x). Sums, products, inverses of units, square roots of 1+4πO and Teichmüller representatives are given by such recursions on digits.
as-functor: Global section of the fixed points over the set of contracting φ; a map h with h∘φ = ψ∘h and h non-expanding sends fixed point to fixed point.
why: completeness for existence: x = 1+px² has no solution in ℤ_(p) for p = 5; the gain of one digit for uniqueness: x = x² has the solutions 0 and 1
origin: native
compute: κ with computable arithmetic and φ a program on digits: relaxed multiplication gives n digits in quasi-linear time; equality of two elements is refuted by a digit and never confirmed by finitely many digits
engines: Sage: ZpER, RelaxedElement_unknown.set (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/relaxed_template.pxi)
formal: mathlib ContractingWith.fixedPoint, ContractingWith.fixedPoint_unique ; new for digit sequences and the digitwise recursion
needs: complete-discretely-valued-fields.digit-expansion complete-discretely-valued-fields.integer-ring
test: x = 1+px² has one solution in ℤ_p, x ≡ 1+p mod p². not: x = x² has one solution in ℤ_p.
from: m:rings:relaxed_elements
