# discrete-valuation-rings: Discrete valuation rings
objects: principal ideal domains R with exactly one nonzero prime ideal m=(π); v:Frac(R)^×→ℤ is determined by R
morphisms: injective local ring morphisms R→S; ramification index e with v_S|_R=e·v_R
kind: existence
paired-with: the pairs (R,π) of discrete-valuation-rings.uniformizer; valued-fields for the field with its valuation
equality: isomorphism of rings; it preserves v and m automatically, not π
forgets-to: discrete-valuation-rings.to-pid discrete-valuation-rings.to-local discrete-valuation-rings.fraction-valued-field
parallel-routes: to Euclidean domains by v, to PIDs, to local rings: all are the same underlying ring, identity cells.

### discrete-valuation-rings.is-dvr
kind: decision
statement: Equivalent for a domain R, not a field: PID and local; Noetherian, local, dimension 1 and normal; Noetherian local with principal m≠0; {x: v(x)≥0} for a surjective v:K^×→ℤ; every x≠0 is uπ^n uniquely.
as-functor: Localisations of Dedekind domains at nonzero primes are the main source.
why: normal: k[[t²,t³]] is local of dimension 1 and not one; Noetherian: valuation ring with value group ℚ
origin: native
compute: test m/m² of dimension 1 at a point of a curve
engines: Oscar: is_normal (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Methods.jl) ; Macaulay2: isNormal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib IsDiscreteValuationRing ; IsDiscreteValuationRing.TFAE
needs: principal-ideal-domains.is-pid local-rings.is-local
test: ℤ_(p), ℤ_p, k[[x]], k[x]_{(x)} are ones; not: k[x,y]_{(x,y)} is one.
from: cat:discrete_valuation:DiscreteValuationRings op:discrete_valuation:DiscreteValuationRings.super_categories ; Mathlib RingTheory/DiscreteValuationRing/TFAE

### discrete-valuation-rings.to-pid
kind: functor
statement: Inclusion into PIDs; δ=v is a Euclidean function: if v(a)≥v(b), rem=0, otherwise q=0, r=a.
as-functor: Factors through Euclidean domains with function v.
why: none
origin: native
compute: compare valuations
engines: Sage: quo_rem, euclidean_degree (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx)
formal: mathlib IsDiscreteValuationRing
needs: discrete-valuation-rings.is-dvr discrete-valuation-rings.valuation euclidean-domains.is-euclidean
test: In ℤ_(2), 6 divided by 4 gives q=0, r=6 since v(6)=1<2, and 8 divided by 4 gives r=0; not: 3 divided by 5 has nonzero remainder in ℤ_(2).
from: op:discrete_valuation:DiscreteValuationRings.ElementMethods.euclidean_degree op:discrete_valuation:DiscreteValuationRings.ElementMethods.quo_rem op:discrete_valuation:DiscreteValuationRings.super_categories

### discrete-valuation-rings.to-local
kind: functor
statement: Inclusion into local rings with local morphisms; m={v≥1}, R^×={v=0}.
as-functor: Morphisms of this category are the injective arrows between such rings in local-rings.
why: injective: ℤ_p→F_p is local and leads out of the category
origin: native
compute: nothing to compute
engines: none
formal: mathlib IsLocalRing ; IsDiscreteValuationRing
needs: discrete-valuation-rings.is-dvr local-rings.local-hom
test: 1+π is a unit; not: π is.
from: op:discrete_valuation:DiscreteValuationRings.super_categories

### discrete-valuation-rings.valuation
kind: map
statement: v(x)=n for x=uπ^n; v(0)=∞; v(xy)=v(x)+v(y); v(x+y)≥min(v(x),v(y)), equality if v(x)≠v(y). Does not depend on π.
as-functor: Monoid isomorphism (R∖0)/R^×≅ℕ; natural for unramified morphisms, multiplied by e otherwise.
why: v(x+y)=min needs distinct values: 1+(−1)
origin: native
compute: count divisions by π; for truncated elements only v(x)<precision is decided
engines: Sage: valuation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx) ; Nemo: valuation (https://github.com/Nemocas/Nemo.jl/blob/master/src/HeckeMoreStuff.jl) ; AbstractAlgebra: valuation (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl) ; PARI: valuation (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IsDiscreteValuationRing.addVal
needs: discrete-valuation-rings.is-dvr unique-factorization-domains.multiplicity
test: v_2(12)=2 in ℤ_(2); not: v(x+y)=min(v(x),v(y)) for x=y=1 in ℤ_(2).
from: op:discrete_valuation:DiscreteValuationRings.ElementMethods.valuation op:discrete_valuation:DiscreteValuationFields.ElementMethods.valuation m:rings:valuation

### discrete-valuation-rings.uniformizer
kind: constructor
statement: π with (π)=m, i.e. v(π)=1; the set of uniformisers is a torsor under R^×. Pairs (R,π) with morphisms sending π to π form the category with chosen uniformiser.
as-functor: Forgetting π is faithful, surjective on objects, not full.
why: no natural choice: automorphisms x↦2x of k[[x]]
origin: native
compute: p for ℤ_(p); x for k[[x]]; element of least positive valuation
engines: Sage: uniformizer (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/valuation.py) ; Hecke: uniformizer (https://github.com/thofma/Hecke.jl/blob/master/src/GenOrd/Ideal.jl)
formal: mathlib Irreducible ; IsDiscreteValuationRing.exists_irreducible
needs: discrete-valuation-rings.valuation
test: 2 and 6 are uniformisers of ℤ_(2); not: 4 is one.
from: op:discrete_valuation:DiscreteValuationRings.ParentMethods.uniformizer op:discrete_valuation:DiscreteValuationFields.ParentMethods.uniformizer

### discrete-valuation-rings.ideals-and-gcd
kind: comparison
statement: The nonzero ideals are m^n, n≥0: a chain anti-isomorphic to ℕ. gcd(a,b)=π^{min(v(a),v(b))}, lcm=π^{max}; m^n/m^{n+1}≅κ after choosing π.
as-functor: Isomorphism of ordered monoids from ideals to ℕ∪{∞} reversed.
why: with a=b=0, gcd=0
origin: derived discrete-valuation-rings.valuation principal-ideal-domains.ideals-as-divisors
compute: compare valuations
engines: Sage: gcd, lcm (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/discrete_valuation.py)
formal: mathlib IsDiscreteValuationRing.idealOrderIsoENat
needs: discrete-valuation-rings.valuation discrete-valuation-rings.uniformizer principal-ideal-domains.ideals-as-divisors
test: In ℤ_(2), gcd(12,8)~4 and lcm(12,8)~8; not: 24 and 8 are not associated in ℤ_(2).
from: op:discrete_valuation:DiscreteValuationRings.ElementMethods.gcd op:discrete_valuation:DiscreteValuationRings.ElementMethods.lcm

### discrete-valuation-rings.fraction-valued-field
kind: functor
statement: R↦(Frac(R),v), with R={v≥0}; Frac(R)=R[1/π].
as-functor: Equivalence between discrete valuation rings with injective local morphisms and discretely valued fields with field morphisms φ such that φ^{-1}(R_L)=R_K.
why: morphisms: ℤ_(2)→ℚ is not local
origin: native
compute: pairs (unit part, exponent)
engines: AbstractAlgebra: fraction_field (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; Sage: fraction_field (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/padic_generic.py)
formal: mathlib IsDiscreteValuationRing, Valuation.integer ; new for the functor
needs: discrete-valuation-rings.is-dvr valued-fields.discrete 023.fraction-field
test: Frac(k[[x]])=k((x)); not: Frac(ℤ_(p))=ℚ_p.
from: cat:discrete_valuation:DiscreteValuationFields op:discrete_valuation:DiscreteValuationFields.super_categories

### discrete-valuation-rings.extensions
kind: constructor
statement: R→S finite, L/K finite separable: S semi-local Dedekind, Σe_if_i=n. S local and totally ramified (f=1): S=R[x]/(E), E Eisenstein: monic, v(a_i)≥1, v(a_0)=1. S local and unramified: S=R[x]/(f), f̄ separable irreducible.
as-functor: Unramified extensions of a complete R ↔ separable extensions of κ (an equivalence); for non-complete R several primes can occur.
why: Eisenstein: v(a_0)=1, x²−4 is reducible; complete for the equivalence
origin: native
compute: Newton polygon and residual polynomials
engines: Hecke: eisenstein_extension, unramified_extension (https://github.com/thofma/Hecke.jl/blob/master/src/LocalField/LocalField.jl) ; PARI: polredabs (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: extension (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/padics/padic_generic.py)
formal: mathlib Polynomial.IsEisensteinAt ; Polynomial.IsEisensteinAt.irreducible
needs: discrete-valuation-rings.valuation dedekind-domains.extension-and-ramification
test: x²−2 over ℤ_2 is Eisenstein with uniformiser √2; not: x²−4 is.
from: Mathlib RingTheory/Polynomial/Eisenstein
