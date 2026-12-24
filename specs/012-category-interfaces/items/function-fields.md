# function-fields: Function fields of one variable
objects: extensions K/k of fields, finitely generated of transcendence degree 1 (k is part of the object)
morphisms: commutative squares: ψ:k→k', φ:K→K' with φ|_k=ψ; for fixed k the k-embeddings, automatically finite
kind: existence
paired-with: function-fields-with-coordinate (a chosen separating element x and generator y); functor function-fields-with-coordinate.forget-coordinate
equality: k-isomorphism; for finite k decidable, Isom sets are finite when the genus of K/k, k perfect, is ≥2 (Hom_k(K,K) is infinite for k finite, by Frobenius powers)
forgets-to: function-fields.to-fields function-fields.constant-field
parallel-routes: (K/k)↦K and (K/k)↦k: two functors to Fields, joined by the inclusion k→K, a non-invertible 2-cell.

### function-fields.is-function-field
kind: decision
statement: K/k with trdeg 1 and finitely generated: for some x∈K transcendental over k, [K:k(x)]<∞; then this holds for every such x.
as-functor: Subfields F, k⊊F⊆K with F⊄k̄ are again function fields.
why: finitely generated: the algebraic closure of k(x) is not one
origin: native
compute: from generators and relations by elimination
engines: Hecke: function_field (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl) ; Sage: FunctionField (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field.py)
formal: mathlib FunctionField (with a chosen k(x)→K), FunctionField.finiteDimensional_of_adjoin_transcendental (every transcendental x)
needs: 023.transcendence-degree 023.fraction-field
test: Frac(k[x,y]/(y²−x³−x)); not: k(x,y) with x,y independent is one.
from: cat:function_fields:FunctionFields op:function_fields:FunctionFields.super_categories m:rings:function_field cap:function-fields.function-fields

### function-fields.to-fields
kind: functor
statement: (K/k)↦K, faithful for fixed k; not full: automorphisms of K need not fix k.
as-functor: From the arrow category of Fields.
why: K=ℂ(x) has automorphisms moving ℂ
origin: native
compute: nothing to compute
engines: none
formal: new
needs: function-fields.is-function-field
test: x↦1/x is a k-automorphism of k(x); not: K determines k among all subfields with trdeg 1 (ℚ(x,y)).
from: op:function_fields:FunctionFields.super_categories

### function-fields.constant-field
kind: functor
statement: k_0=algebraic closure of k in K, finite over k. K/k is geometrically connected if k_0/k is purely inseparable; k_0=k is assumed by replacing k with k_0.
as-functor: Functor (K/k)↦k_0. Constant extension K⊗_kk' is a field for separable k'/k when k_0=k.
why: k_0=k: ℝ(x,y), x²+1=0 has k_0=ℂ
origin: native
compute: integral elements of all places; factorisation over k̄
engines: Sage: constant_field, exact_constant_field (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py)
formal: mathlib integralClosure
needs: function-fields.is-function-field 023.algebraic-element
test: ℚ(x)(√2) has constant field ℚ(√2); not: every function field has k_0=k.
from: cap:function-fields.function-fields

### function-fields.places
kind: constructor
statement: A place P: a discrete valuation ring O_P with k⊂O_P⊂K, Frac O_P=K; κ_P/k finite, deg P=[κ_P:k]; v_P:K^×→ℤ. Points of the unique regular projective curve with function field K.
as-functor: Contravariant in K: restriction Places(K')→Places(K), with Σe_if_i=[K':K] for finite extensions.
why: v_P trivial on k: automatic for finite k
origin: native
compute: maximal ideals of the finite maximal order and of the infinite one
engines: Sage: places (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py), places_finite (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field.py), places_infinite (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py) ; Hecke: function_field (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl)
formal: mathlib ValuationSubring
needs: function-fields.is-function-field valued-fields.discrete valued-fields.extension-of-valuations
test: k(x): monic irreducible polynomials and ∞ (v_∞=−deg), infinitely many; not: all places have degree 1 for k=F_q.
from: cap:function-fields.ideals-orders-and-places m:rings:places

### function-fields.divisors
kind: functor
statement: Div(K)=ℤ^(Places), deg(Σn_PP)=Σn_Pdeg P; div:K^×→Div(K), f↦Σv_P(f)P, deg div(f)=0, kernel k_0^×. Pic(K)=Div/div(K^×), Pic⁰ the degree-0 part. Support, sums, effective part.
as-functor: Pullback along K→K' multiplies degree by [K':K] (over the same k_0); norm pushforward.
why: f≠0
origin: native
compute: factorisation of ideals in the two maximal orders
engines: Sage: divisor, degree (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/divisor.py) ; Hecke: divisor (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/ClassUnitGroup.jl)
formal: lean-categories LeanCategories.Algebra.NormalizedDiscretePlaceData, LeanCategories.Algebra.FunctionFieldDivisorData, LeanCategories.Algebra.functionFieldPrincipalDivisorData, LeanCategories.Algebra.FunctionFieldDivisorClassGroupData, LeanCategories.Algebra.functionFieldDivisorDegreeData, LeanCategories.Algebra.FunctionFieldDegreeZeroClassData (definitions, degree over F_p) ; new for finite support, deg div(f)=0 and the kernel k_0^×
needs: function-fields.places 001.finitely-supported-functions dedekind-domains.ideal-factorisation
test: div(x)=(0)−(∞) on k(x); not: every degree-0 divisor is principal.
from: cap:function-fields.divisors-and-differentials

### function-fields.riemann-roch
kind: theorem
statement: L(D)={f: div f+D≥0}∪{0}, ℓ(D)=dim_{k_0}L(D)<∞; ℓ(D)−ℓ(W−D)=deg D+1−g for a canonical divisor W, g=ℓ(W), deg W=2g−2.
as-functor: L is monotone in D with values in finite-dimensional subspaces of K; L(D+div f)=f^{-1}L(D).
why: k_0=k for degrees and dimensions over the same field
origin: native
compute: Hess: reduced bases of lattices over k[x] and k[1/x]_∞
engines: Sage: basis_function_space (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/divisor.py), dimension (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/divisor.py) ; Hecke: riemann_roch_space (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl), genus (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl)
formal: new
needs: function-fields.divisors function-fields.differentials
test: g=0: ℓ(n∞)=n+1; elliptic: ℓ(nO)=n, n≥1; not: ℓ(D)=deg D+1−g always (D=0, g≥1).
from: cap:function-fields.divisors-and-differentials m:rings:genus

### function-fields.differentials
kind: functor
statement: Ω_{K/k}, one-dimensional over K for K/k separably generated, basis dx for separating x; v_P(ω), div(ω), residue res_P(ω)∈κ_P with ΣTr res_P(ω)=0. Derivations Der_k(K)=Hom(Ω,K); higher derivations; Cartier operator in char p.
as-functor: Covariant in K; trace for finite separable extensions.
why: separating: d(x^p)=0 in char p
origin: derived 022.kahler-differentials
compute: ω=f dx; local expansions at P
engines: Sage: residue, divisor, cartier (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/differential.py) ; Hecke: differential (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Differential.jl)
formal: mathlib KaehlerDifferential
needs: 022.kahler-differentials function-fields.places complete-discretely-valued-fields.is-complete
test: div(dx)=−2∞ on k(x); res_0(dx/x)=1; not: a nonzero ω on k(x) can have no poles.
from: cap:function-fields.divisors-and-differentials cap:function-fields.function-fields

### function-fields.genus
kind: map
statement: g=ℓ(W)=dim_{k_0} of holomorphic differentials ≥0. Hurwitz for separable K'/K with same constants: 2g'−2=[K':K](2g−2)+deg Diff.
as-functor: Invariant of K/k_0; unchanged under separable constant extension; g(F)≤g(K) for F⊆K separable.
why: separable: constant extensions that are inseparable can lower g
origin: native
compute: degree of the discriminant, or Riemann–Roch
engines: Sage: genus (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py) ; Hecke: genus (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl) ; Singular: genus (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: function-fields.riemann-roch dedekind-domains.different-and-discriminant
test: y²=f(x), f squarefree of degree 2g+1 or 2g+2, char≠2; not: g>0 for y²=x³.
from: cap:function-fields.divisors-and-differentials m:rings:genus

### function-fields.jacobian-group
kind: constructor
statement: For k finite, Pic⁰(K) is finite of order h=L(1). Elements as reduced divisors D−g·P_0 with P_0 of degree 1: Hess (ideals of the two orders), unique Hess (normal form), Khuri-Makdisi (subspaces of L(D_0)). Addition by reduction.
as-functor: Functor of K by pullback and norm; the point group of the Jacobian when a degree-1 divisor exists.
why: a degree-1 divisor to identify Pic⁰ with J(k); k finite for finiteness
origin: native
compute: Riemann–Roch reduction; order from L-polynomial or p-adic point counting
engines: Sage: jacobian (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field.py) ; Hecke: class_group (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/ClassUnitGroup.jl)
formal: mathlib FunctionField.classNumber (class number of the ring of integers) ; new for the group of degree zero classes
needs: function-fields.riemann-roch function-fields.zeta-function
test: y²=x³+x over F_5: h=4; not: Pic⁰(k(x))≠0.
from: cap:function-fields.function-field-jacobians

### function-fields.zeta-function
kind: constructor
statement: k=F_q=k_0: Z(t)=Π_P(1−t^{deg P})^{-1}=exp(ΣN_nt^n/n)=L(t)/((1−t)(1−qt)), L∈ℤ[t] of degree 2g, L(t)=q^gt^{2g}L(1/(qt)), reciprocal roots of absolute value √q (Weil).
as-functor: Isogeny invariant; N_n=q^n+1−Σα_i^n.
why: finite k
origin: native
compute: count N_1..N_g; p-adic methods
engines: Sage: L_polynomial, number_of_rational_places (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py)
formal: new
needs: function-fields.places function-fields.genus polynomial-rings.symmetric-and-newton
test: y²=x³+x over F_5: N_1=4, L=1−2t+5t², L(1)=4; not: L has odd degree for some K.
from: cap:function-fields.function-field-jacobians m:rings:is_weil_polynomial

### function-fields.orders-and-ideals
kind: functor
statement: For finite nonempty S of places: O_S={f: v_P(f)≥0, P∉S} is a Dedekind domain with Frac=K and unit group of rank |S|−1 modulo k_0^× when k is finite; every place not in S is a maximal ideal. Cl(O_S)=Pic(K)/⟨S⟩.
as-functor: S⊆S' gives O_S⊆O_{S'}.
why: S nonempty: O_∅=k_0
origin: native
compute: integral closure of k[x] in K; Hermite forms over k[x]
engines: Sage: maximal_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py), maximal_order_infinite (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py) ; Hecke: finite_maximal_order, infinite_maximal_order (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl)
formal: mathlib FunctionField.ringOfIntegers (places over infinity) ; new for a general set of places
needs: function-fields.places dedekind-domains.fractional-ideal dedekind-domains.class-group
test: K=k(x), S={∞}: O_S=k[x]; not: O_S^×/k_0^× is infinite for |S|=1.
from: cap:function-fields.ideals-orders-and-places

### function-fields.curve-equivalence
kind: comparison
statement: Function fields over k (k-embeddings) ≃ opposite of regular integral projective curves over k with finite dominant morphisms. C is geometrically connected iff k_0/k is purely inseparable; for k perfect k_0=k iff C is geometrically integral.
as-functor: Contravariant equivalence C↦k(C).
why: finite dominant morphisms: constant maps give no field map; regular: the cuspidal cubic and ℙ¹ have the same function field
origin: native
compute: normalisation of a plane model
engines: Oscar: function_field (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/FunctionField/FunctionFields.jl) ; Singular: normal (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib AlgebraicGeometry.Scheme.functionField (on objects) ; new for the equivalence
needs: function-fields.is-function-field function-fields.places
test: ℙ¹↔k(x); not: two birational singular curves are isomorphic.
from: Hartshorne I.6 ; Oscar function_field
