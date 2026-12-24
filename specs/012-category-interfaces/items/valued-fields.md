# valued-fields: Fields with a chosen valuation
objects: (K,Γ,v): K a field, Γ a linearly ordered abelian group, v:K→Γ∪{∞} surjective with v(x)=∞ iff x=0, v(xy)=v(x)+v(y), v(x+y)≥min(v(x),v(y))
morphisms: φ:K→L with a strictly increasing group morphism i:Γ_K→Γ_L and v_L∘φ=i∘v_K; equivalently φ^{-1}(O_L)=O_K. With i only weakly increasing every coarsening of v would be a morphism and residue fields would not be functorial
kind: chosen
paired-with: 023-fields; functor valued-fields.forget-valuation. Archimedean absolute values are objects of valued-fields.absolute-value only
equality: (K,v)=(K,v') when an ordered isomorphism of value groups carries v to v', i.e. when valuation rings are equal
forgets-to: valued-fields.forget-valuation valued-fields.valuation-subring
parallel-routes: residue field of the valuation ring, and K: two functors to Fields without a 2-cell.

### valued-fields.valuation
kind: constructor
statement: v as above. Trivial v: Γ=0. v(±1)=0; v(x+y)=min if v(x)≠v(y); v(Σx_i)=∞ needs the minimum attained twice.
as-functor: Points of the set Val(K); contravariant in K by restriction.
why: ordered Γ; the axiom on sums: v=−log|·| on ℚ fails for 1+1
origin: native
compute: for given K: orders at primes, degrees, Gauss extensions
engines: Nemo: valuation (https://github.com/Nemocas/Nemo.jl/blob/master/src/HeckeMoreStuff.jl) ; PARI: valuation (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: valuation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx)
formal: mathlib Valuation, AddValuation, Valuation.one (trivial), Valuation.map_add_eq_of_lt_left, Valuation.exists_map_eq_of_map_sum_eq_zero (minimum attained twice)
needs: 023.is-field 009.linear-order
test: On ℚ: v_p for each prime and the trivial one; not: v(x)=−log_2|x| is one.
from: cap:valuations.nonarchimedean cap:valuations.padic-valuation-object

### valued-fields.forget-valuation
kind: functor
statement: (K,v)↦K, faithful, surjective on objects (trivial valuation), not full.
as-functor: Fibre over K: the Zariski–Riemann set of valuation rings of K.
why: φ:ℚ→ℚ is the identity and is no morphism v_2→v_3
origin: native
compute: nothing to compute
engines: none
formal: mathlib Valuation.one (trivial valuation, for surjectivity), Valued (class of a ring with a valuation and its uniform structure) ; new for the category of valued fields and the functor
needs: valued-fields.valuation
test: K=F_p-algebraic fields have only the trivial valuation; not: every field has a nontrivial valuation.
from: cap:valuations.nonarchimedean

### valued-fields.valuation-subring
kind: functor
statement: O_v={v≥0}, m_v={v>0}, κ_v=O_v/m_v. O_v is a valuation ring with Frac=K; Γ≅K^×/O_v^×. Conversely each valuation ring O of K gives v:K→K^×/O^×∪{∞}.
as-functor: Equivalence between valued fields and pairs (K,O); primes of O ↔ convex subgroups of Γ.
why: equivalence is up to isomorphism of Γ
origin: native
compute: test v(x)≥0
engines: none
formal: mathlib Valuation.valuationSubring, ValuationSubring, ValuationSubring.valuation (converse), ValuationSubring.ValueGroup ; new as a functor
needs: valued-fields.valuation bezout-domains.is-valuation-ring local-rings.is-local
test: v_p on ℚ: O=ℤ_(p), κ=F_p, uniformiser p; not: O=ℤ_p.
from: cap:valuations.padic-valuation-object ; Mathlib RingTheory/Valuation/ValuationSubring

### valued-fields.residue-map-and-lift
kind: map
statement: O_v→κ_v, x↦x̄, a ring morphism; a lift is a set-theoretic section κ_v→O_v. Extended to K as a place K→κ_v∪{∞}.
as-functor: Functor (K,v)↦κ_v to Fields; O_v→κ_v natural.
why: the section is a ring morphism only in special cases (k⊂k[[x]]); none for ℤ_p→F_p
origin: native
compute: numerators and denominators mod p; representatives 0..p−1 or Teichmüller
engines: Sage: reduce (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py), lift (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; Hecke: residue_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/ResidueField.jl)
formal: mathlib IsLocalRing.residue, IsLocalRing.residue_surjective, Valuation.valuationSubring (the local ring) ; new for the place K → κ_v ∪ {∞}
needs: valued-fields.valuation-subring local-rings.residue-field
test: 3/5 mod 2 is 1; not: 3/2 has a residue at 2.
from: cap:valuations.padic-valuation-object

### valued-fields.rank-and-discreteness
kind: decision
statement: Rank=number of nonzero convex subgroups of Γ, Γ included when Γ≠0 (order type in general); rank 0 iff v is trivial; rank 1 iff Γ≠0 embeds in ℝ as an ordered group (Hölder); discrete of rank 1 iff Γ≅ℤ.
as-functor: Rank is invariant under finite extensions: Γ_L/Γ_K is finite.
why: Γ=ℤ² lexicographic has rank 2
origin: native
compute: from the presentation of Γ: convex subgroups of a finitely generated ordered group
engines: Nemo: valuation (https://github.com/Nemocas/Nemo.jl/blob/master/src/HeckeMoreStuff.jl)
formal: mathlib Valuation.RankOne (with a chosen embedding), Archimedean.exists_orderAddMonoidHom_real_injective (Hölder), Valuation.IsRankOneDiscrete, Valuation.IsRankOneDiscrete.valueGroup₀_equiv_withZeroMulInt (Γ ≅ ℤ) ; new for the rank by convex subgroups
needs: valued-fields.valuation
test: v_p has rank 1; not: ℤ² lex embeds in ℝ as an ordered group.
from: cap:valuations.nonarchimedean

### valued-fields.discrete
kind: functor
statement: Full subcategory of (K,v) with Γ=ℤ: discretely valued fields; O_v is a discrete valuation ring; a uniformiser is π with v(π)=1; x=uπ^{v(x)}.
as-functor: Equivalent to discrete valuation rings with maps φ satisfying φ^{-1}(O_L)=O_K.
why: surjective onto ℤ fixes the scale: e·v is a non-normalised copy
origin: native
compute: v(x), unit part
engines: Sage: valuation (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/discrete_valuation.py), uniformizer (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/valuation.py) ; Hecke: uniformizer (https://github.com/thofma/Hecke.jl/blob/master/src/GenOrd/Ideal.jl)
formal: mathlib Valuation.IsRankOneDiscrete, Valuation.IsUniformizer, Valuation.valuationSubring_isDiscreteValuationRing, Valuation.exists_pow_Uniformizer ; new for the full subcategory
needs: valued-fields.rank-and-discreteness valued-fields.valuation-subring
test: (ℚ,v_5), (k(x),ord_x); not: Q̄_p with v_p is discrete.
from: cat:discrete_valuation:DiscreteValuationFields op:discrete_valuation:DiscreteValuationFields.super_categories op:discrete_valuation:DiscreteValuationFields.ParentMethods.uniformizer

### valued-fields.absolute-value
kind: constructor
statement: |·|:K→ℝ_{≥0} with |x|=0 iff x=0, multiplicative, |x+y|≤|x|+|y|. Non-archimedean iff |x+y|≤max iff |n·1|≤1 for all n; then −log|·| is a valuation of rank ≤1. Equivalent iff |·|'=|·|^s, s>0, iff same topology. A place is an equivalence class.
as-functor: Functor to topological fields.
why: triangle inequality: |·|^s fails it for the real absolute value with s>1
origin: native
compute: exact for rational values |x|_p=p^{−v(x)}
engines: Sage: abs (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/complex_double.pyx) ; PARI: norm (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib AbsoluteValue ; AbsoluteValue.IsNontrivial ; IsNonarchimedean
needs: valued-fields.valuation
test: |12|_2=1/4; not: |1+1|_2=2.
from: Mathlib Analysis/Normed/Field/WithAbs ; cap valuations.nonarchimedean

### valued-fields.ostrowski-and-product-formula
kind: theorem
statement: Nontrivial places of ℚ: the primes and ∞. Of k(x) trivial on k: monic irreducible polynomials and 1/x. Product formula: Π_v|x|_v=1 for x≠0 with normalised absolute values; Artin–Whaples: a field with a product formula in which some place is archimedean, or discrete with finite residue field, is a global field.
as-functor: For a number field K: bijection {nontrivial places of K}↔Max(O_K)⊔{archimedean places}, contravariant in K.
why: trivial on k: k(x) for k=ℚ has others extending v_p; the place with finite residue field: k(x) has a product formula for every field k, and ℂ(x) is not global; x≠0
origin: native
compute: factor numerator and denominator
engines: Sage: places (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; Hecke: infinite_places (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/InfinitePlaces.jl)
formal: mathlib Rat.AbsoluteValue.equiv_real_or_padic, RatFunc.valuation_isEquiv_infty_or_adic, NumberField.prod_abs_eq_one (number fields) ; new for the product formula of k(x) and the theorem of Artin–Whaples
needs: valued-fields.absolute-value dedekind-domains.valuation-at-prime
test: 6: 6·(1/2)·(1/3)=1; not: the product over finite places alone is 1.
from: m:rings:places ; Mathlib NumberTheory/Ostrowski

### valued-fields.weak-approximation
kind: theorem
statement: For pairwise inequivalent nontrivial absolute values |·|_1..|·|_n on K and x_i∈K, ε>0 there is x∈K with |x−x_i|_i<ε. K is dense in ΠK_i.
as-functor: Density of the diagonal in the product of topological fields; generalises the Chinese remainder theorem.
why: inequivalent; finite n: for all places of ℚ at once it fails by the product formula
origin: native
compute: powers of elements a with |a|_1>1, |a|_i<1; for primes, CRT
engines: PARI: idealchinese (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib AbsoluteValue.denseRange_algebraMap_pi
needs: valued-fields.absolute-value principal-ideal-domains.chinese-remainder
test: x∈ℚ near 1 at 2 and near 0 at 3 and at ∞ exists; not: x with |x|_v<1 for all places v and x≠0 exists.
from: Mathlib Analysis/AbsoluteValue ; PARI idealchinese

### valued-fields.extension-of-valuations
kind: constructor
statement: For L/K algebraic, v extends to L; extensions to finite L ↔ primes of the integral closure of O_v over m_v; Σe_if_i≤[L:K], equality for discrete v and L/K separable. If K is Henselian, e.g. complete of rank 1, the extension to L of degree n is unique: w(x)=v(N_{L/K}(x))/n.
as-functor: Fibres of Val(L)→Val(K), transitive under Aut(L/K) for normal L/K.
why: equality fails with defect; uniqueness needs Henselian: v_5 has two extensions to ℚ(i)
origin: native
compute: MacLane's augmented valuations; factorisation over the completion
engines: Sage: extensions (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/valuation.py), mac_lane_approximants (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/valuation/valuation.py) ; Hecke: prime_decomposition (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/Ideal/Prime.jl) ; PARI: idealprimedec (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Valuation.HasExtension (the relation), LocalSubring.exists_le_valuationSubring (dominating valuation ring), spectralNorm, spectralNorm_unique (complete K), Ideal.sum_ramification_inertia_eq_finrank (finite flat case) ; lean-categories LeanCategories/Algebra/ValuationExtensionOrbitData.lean (ValuationExtensionData: the set of extensions) ; new for the correspondence with primes, the inequality Σe_if_i ≤ [L:K] and the norm formula
needs: valued-fields.valuation 023.extension-degree dedekind-domains.extension-and-ramification
test: v_3 has one extension to ℚ(i), e=1,f=2; not: v_5 has one.
from: cap:valuations.padic-valuation-object ; Sage mac_lane

### valued-fields.valuations-on-polynomial-rings
kind: constructor
statement: Gauss valuation on K[x]: v(Σa_ix^i)=min v(a_i). Monomial with weight μ: min(v(a_i)+iμ). Augmentation of v by a key polynomial φ and μ>v(φ): w(Σc_iφ^i)=min(v(c_i)+iμ), deg c_i<deg φ. For v discrete of rank 1 every real-valued extension of v to K[x] is reached from a monomial valuation by a finite or countable chain of augmentations, as its last term or its limit (MacLane); the limit may take the value ∞ on the multiples of one polynomial.
as-functor: Order on Val(K[x]) by pointwise ≤; augmentation increases.
why: φ key (monic, irreducible for v, minimal): otherwise w is not multiplicative
origin: native
compute: φ-adic expansion
engines: Sage: GaussValuation, augmentation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/valuation/gauss_valuation.py)
formal: mathlib Polynomial.gaussNorm (with weight c, so also the monomial case, real-valued), Polynomial.gaussNorm_isAbsoluteValue ; new for general value groups, augmentations and the theorem of MacLane
needs: valued-fields.valuation 022.polynomial-ring
test: Gauss valuation for v_2: v(2x+4)=1; not: v(f)=v(leading coefficient).
from: cap:valuations.padic-valuation-object cap:valuations.nonarchimedean ; MacLane 1936

### valued-fields.newton-polygon
kind: constructor
statement: For f=Σa_ix^i with a_0a_n≠0: the lower convex hull of (i,v(a_i)). An edge of slope −λ and horizontal length l means exactly l roots of valuation λ in the algebraic closure of the completion (Henselisation).
as-functor: NP(fg)=Minkowski sum of NP(f) and NP(g).
why: a_0≠0, else roots with v=∞; the roots live over a Henselian field for a grouping into factors over K
origin: native
compute: convex hull of finitely many points
engines: Sage: newton_slopes (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; PARI: newtonpoly (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Hecke: newton_polygon (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/MaxOrd/Polygons.jl)
formal: lean-categories LeanCategories/Algebra/NewtonPolygonData.lean (newtonPolygonFromHeights: the lower convex envelope) ; new for the theorem on slopes and valuations of roots
needs: valued-fields.valuation 022.polynomial-ring valued-fields.extension-of-valuations
test: x²+2x+8 at 2: points (0,3),(1,1),(2,0): valuations 2 and 1; not: a polynomial with one slope is irreducible (x²−1).
from: m:rings:newton_slopes

### valued-fields.completion
kind: universal
statement: K̂ = completion of K for the uniformity with basis {v(x−y)>γ}, γ∈Γ: a valued field with K dense, the same value group Γ and the same residue field. For trivial v, K̂=K. For an archimedean absolute value the same construction gives ℝ or ℂ.
as-functor: Left adjoint of the inclusion of complete valued fields, on the subcategory of morphisms with i(Γ_K) cofinal in Γ_L or v_K trivial; these are the continuous ones.
why: cofinal: k(y) with v_y lies in k(y)((x)) with the composite rank 2 valuation, which is complete, but k((y)) does not embed over k(y): for char k≠2 the root of 1+y in k((y)) is missing
origin: native
compute: elements as Cauchy approximations with a precision; for discrete v see complete-discretely-valued-fields.precision-models
engines: Sage: completion (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py)
formal: mathlib Valued.valuedCompletion ; UniformSpace.Completion
needs: valued-fields.valuation valued-fields.valuation-subring uniform-spaces.completion
test: (ℚ,v_p) gives ℚ_p with residue field F_p. not: ℚ is complete for v_p.
from: ; Mathlib Topology/Algebra/Valued/ValuedField.lean; Bourbaki, Commutative Algebra VI §5

### valued-fields.coarsening-and-composition
kind: constructor
statement: For a convex subgroup H⊆Γ: the coarsening v_H:K→Γ/H∪{∞} and the valuation v̄ induced by v on the residue field of v_H, with value group H. Conversely a valuation w on K and a valuation u on κ_w give a composite, with valuation ring the preimage of O_u in O_w, up to equivalence. Coarsenings of v ↔ convex subgroups of Γ ↔ prime ideals of O_v ↔ rings between O_v and K.
as-functor: Order isomorphism between convex subgroups and overrings; reverses inclusion of prime ideals.
why: convex: otherwise Γ/H has no induced order. Composite only up to equivalence: Γ is an extension of Γ_w by Γ_u, given by K and not by the two groups alone
origin: native
compute: from generators of Γ and the values of elements
engines: none
formal: mathlib ValuationSubring.ofPrime, ValuationSubring.primeSpectrumOrderEquiv (primes of O_v ↔ rings between O_v and K) ; new for the convex subgroups of Γ and for composite valuations
needs: valued-fields.valuation-subring valued-fields.rank-and-discreteness
test: on k((y))((x)) the rank 2 valuation in ℤ² lex is the composite of v_x and v_y. not: v_p on ℚ has a coarsening other than itself and the trivial one.
from: ; Mathlib RingTheory/Valuation/ValuationSubring
