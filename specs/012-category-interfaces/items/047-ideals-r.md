# 047-ideals-r: Ideals of a ring R
objects: for a fixed ring R, the left ideals I⊆R (additive subgroups with RI⊆I). For commutative R these are the ideals; for general R the two-sided ideals are the objects also closed under right multiplication (020.two-sided-ideal)
morphisms: one arrow I→J exactly when I⊆J (a partially ordered set). Module maps between ideals are morphisms of 025 after 047.to-modules, not of this category.
kind: existence
paired-with: generated-ideals (an ideal with a chosen generating family); functor generated-ideals.forget-generators
equality: ideals: mutual containment, decidable when membership of generators is; equality of ideals differs from isomorphism of the underlying modules (2ℤ≅3ℤ) and from equality of generating families. Isomorphism in this category is equality.
forgets-to: 047.to-submodules 047.to-modules 047.cyclic-quotient
parallel-routes: to modules through submodules or directly: cell 047.to-modules (identity components). To rings by R/I and to modules by R/I: cell 047.quotient-comparison.

### 047.ideal
kind: constructor
statement: An ideal of R is a subset I containing 0, closed under + and under r·−; a point *→Ideal(R). Ideal(R) is a complete modular lattice with least element 0 and greatest R.
as-functor: Point of the poset Ideal(R); R↦Ideal(R) is covariant by extension and contravariant by contraction.
why: none
origin: native
compute: representable by finite generators when I is finitely generated; for uncountably many ideals no enumeration exists
engines: Sage: Ideal_generic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py), ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py) ; AbstractAlgebra: ideal (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Ideal.jl) ; Oscar: ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; GAP: LeftIdeal (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: ideal (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal ; Submodule.completeLattice
needs: 028.submodule 020.operations
test: The ideals of ℤ/12 form the divisor lattice of 12 with 6 elements; not: {0,3,6} is an ideal of ℤ/12.
from: api:047-A01 leaf:047-r01 cat:commutative_ring_ideals:CommutativeRingIdeals op:rings:Rings.ParentMethods.ideal op:fields:Fields.ParentMethods.ideal m:rings:Ideal m:rings:Ideal_generic m:rings:ideal op:commutative_ring_ideals:CommutativeRingIdeals.super_categories

### 047.core
kind: comparison
statement: The core of Ideal(R) is the discrete category on the set of ideals, since I⊆J⊆I gives I=J.
as-functor: Equivalence Core(Ideal(R))≃Disc(set of ideals).
why: none
origin: native
compute: nothing to compute
engines: none
formal: new (antisymmetry of ≤)
needs: 047.ideal
test: 2ℤ and 3ℤ are not isomorphic here; not: 2ℤ≇3ℤ as ℤ-modules.
from: api:047-A01 leaf:047-r01

### 047.containment
kind: decision
statement: Whether I⊆J; equality is containment both ways.
as-functor: The hom-sets of the poset, empty or a point; preserved by extension and contraction.
why: none
origin: derived 047.membership
compute: I with finite generators and J with a membership test
engines: Oscar: issubset (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubModuleOfFreeModule.jl) ; Macaulay2: isSubset (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib IsMemLE.le_iff_mem_imp_mem
needs: 047.ideal 047.membership
test: (4,6)⊆(2) and (4,6)=(2) in ℤ; not: (x²,y²)=(x²,xy,y²) in ℚ[x,y].
from: api:047-A01 leaf:047-r01 api:047-A15 leaf:047-r15 m:rings:divides ; survey 4.3

### 047.membership
kind: decision
statement: Whether a∈I, for a∈R; equivalently π(a)=0 in R/I. For I=(a_1..a_k) a positive answer has a certificate a=Σr_ia_i, supplied in generated-ideals.
as-functor: Characteristic map U(R)→{0,1} of I; contravariantly natural for contractions.
why: no finite certificate of non-membership exists in general
origin: native
compute: ℤ and Euclidean domains: division by the gcd; polynomial rings over computable fields, ℤ, ℤ/n: Gröbner bases; orders: Hermite forms; undecidable for some finitely generated ideals in noncommutative free algebras
engines: Sage: reduce (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Oscar: ideal_membership (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl), radical_membership (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Macaulay2: isMember (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: reduce (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: contains (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/ideals.py)
formal: mathlib Submodule.Quotient.mk_eq_zero ; Ideal.Quotient.eq_zero_iff_mem
needs: 047.ideal
test: x³+y³∈(x+y) in ℤ[x,y]; not: x∈(2x) in ℤ[x].
from: api:047-A15 leaf:047-r15 api:022-A13 leaf:022-r13 m:rings:reduce ; survey 4.3

### 047.to-submodules
kind: functor
statement: I↦(I↪R), a subobject of the left module R; I⊆J gives the inclusion triangle.
as-functor: Isomorphism of posets Ideal(R)≅028 submodules of the regular module.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib Ideal (abbreviation of Submodule R R)
needs: 047.ideal 028.submodule
test: The subobject of (6)⊂ℤ is the image of multiplication by 6; not: every submodule of R² is an ideal.
from: api:047-A02 leaf:047-r02

### 047.to-modules
kind: functor
statement: I↦I as a left R-module, I⊆J↦the inclusion map.
as-functor: Faithful, not full functor to 025; the composite of 047.to-submodules with the domain functor, equal to it by the identity cell.
why: not full: multiplication by 3, 2ℤ→2ℤ, is a module map and not an inclusion
origin: derived 047.to-submodules 028.domain
compute: presentation by syzygies of generators
engines: Macaulay2: module (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Sage: free_module (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ring_extension.pyx) ; Oscar: ideal_as_module (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl)
formal: mathlib Submodule.subtype
needs: 047.to-submodules
test: 2ℤ≅3ℤ as modules by 2n↦3n; not: this isomorphism is an arrow of Ideal(ℤ).
from: api:047-A02 leaf:047-r02 cat:ring_ideals:RingIdeals

### 047.cyclic-quotient
kind: functor
statement: I↦R/I with I⊆J↦the projection R/I→R/J; a left module generated by 1̄, and a ring if I is two-sided.
as-functor: Functor Ideal(R)→cyclic modules under R; fully faithful onto quotients of R as an object under R.
why: none
origin: derived 047.to-submodules 025.quotient
compute: normal forms modulo I
engines: none
formal: mathlib Submodule.factor ; Ideal.Quotient.factor
needs: 047.to-submodules 025.quotient
test: ℤ/12→ℤ/4 is the arrow for 12ℤ⊆4ℤ; not: 4ℤ⊆12ℤ.
from: api:047-A09 leaf:047-r09 ; 085 cyclic modules

### 047.quotient-comparison
kind: cell
statement: For I two-sided the additive group of the ring R/I and the additive group of the module R/I are the same quotient of R, by the identity.
as-functor: Invertible 2-cell between the two composites from pairs (R,I) to abelian groups.
why: none
origin: native
compute: identity
engines: none
formal: new (reflexivity; both are quotients by the same subgroup)
needs: 047.cyclic-quotient 020.quotient
test: The element 7+5ℤ is the same in both; not: R/I has a ring structure for the left ideal M_2(ℚ)E11 compatible with the projection.
from: api:047-A09

### 047.zero-and-unit
kind: constructor
statement: The zero ideal {0} and the unit ideal R=(1); I=R iff 1∈I iff I contains a unit.
as-functor: Least and greatest points of the poset; preserved by extension; contraction preserves R.
why: none
origin: derived 047.generated-by
compute: test of 1∈I
engines: Sage: zero_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rngs.py), unit_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/order.py) ; AbstractAlgebra: is_one (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Residue.jl) ; Macaulay2: isUnit (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Ideal.eq_top_iff_one
needs: 047.generated-by 047.membership
test: (4,9)=ℤ; not: (2,x)=ℤ[x].
from: api:047-A13 leaf:047-r13 op:rngs:Rngs.ParentMethods.zero_ideal op:rings:Rings.ParentMethods.unit_ideal m:rings:is_trivial

### 047.generated-by
kind: universal
statement: For A⊆U(R) or a family a:S→U(R), (A)=smallest ideal containing A = image of the module map R^(S)→R, e_s↦a_s = finite sums Σr_sa_s. (∅)=0. Principal case (a)=Ra. (A)⊆I iff A⊆I.
as-functor: Left adjoint of the inclusion Ideal(R)→subsets of U(R); a closure operator.
why: none
origin: derived 025.free 025.image
compute: trivial from the family; the family is data of generated-ideals
engines: Sage: ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py), principal_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rngs.py) ; AbstractAlgebra: ideal (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Ideal.jl) ; Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; GAP: LeftIdealByGenerators (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Ideal.span ; Ideal.span_le
needs: 047.ideal 025.free 025.image
test: (4,6)=(2) in ℤ; not: (2,x) in ℤ[x] is principal.
from: api:047-A03 leaf:047-r03 api:022-A03 leaf:022-r03 op:rngs:Rngs.ParentMethods.principal_ideal

### 047.sum
kind: universal
statement: I+J={x+y}; ΣI_λ is the join: ΣI_λ⊆K iff all I_λ⊆K. For finite families of principal ideals it is the generated ideal. Associative, commutative, idempotent, with neutral element 0.
as-functor: Join functor Ideal(R)^Λ→Ideal(R), left adjoint of the diagonal; preserved by extension. The neutral element 0 of the sum is not the identity arrow of I.
why: none
origin: native
compute: union of generating families
engines: Oscar: + (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; SymPy: union (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/ideals.py)
formal: mathlib Submodule.add_eq_sup ; Submodule.mem_sup
needs: 047.ideal 047.generated-by
test: 4ℤ+6ℤ=2ℤ; not: I+J is the set union of I and J.
from: api:047-A04 leaf:047-r05 api:047-A13 leaf:047-r13 api:047-A14 leaf:047-r14

### 047.intersection
kind: universal
statement: I∩J, and ∩I_λ for arbitrary families, is the meet: K⊆∩I_λ iff K⊆I_λ for all λ; pullback of the inclusions into R.
as-functor: Meet functor, right adjoint of the diagonal; preserved by contraction.
why: none
origin: derived 028.intersection 047.to-submodules
compute: finite intersections in polynomial rings: eliminate t from tI+(1−t)J; ℤ: lcm; modules: kernels
engines: Sage: intersection (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: intersect (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpolyquo-localizations.jl) ; Macaulay2: intersect (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: intersect (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: intersect (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/ideals.py)
formal: mathlib Submodule.mem_inf ; Submodule.mem_iInf
needs: 047.ideal 047.to-submodules
test: 4ℤ∩6ℤ=12ℤ and (x)∩(y)=(xy); not: (x)∩(x,y)²=(x²,xy) equals (x²) in ℚ[x,y].
from: api:047-A13 leaf:047-r13 api:047-A14 leaf:047-r14 m:rings:intersection ; survey 4.5

### 047.product
kind: map
statement: IJ={finite sums Σx_iy_i}, for commutative R (or two-sided ideals); generated by products of generators; IJ⊆I∩J, with IJ+JI=I∩J if I+J=R, so IJ=I∩J for commutative R; I(J+K)=IJ+IK; unit R.
as-functor: Monoidal structure on Ideal(R), monotone in both arguments; extension is monoidal: (IJ)S=IS·JS for commutative S.
why: equality needs coprimality: (2)(2)=(4)≠(2)∩(2). Commutativity: for left ideals IJ is a left ideal, but not contained in I
origin: native
compute: products of generators
engines: Oscar: * (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: mult (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: product (https://github.com/sympy/sympy/blob/master/sympy/polys/agca/ideals.py)
formal: mathlib Ideal.mul_mono ; Ideal.span_mul_span
needs: 047.generated-by 047.intersection
test: (2,x)(3,x)=(6,x) in ℤ[x]; not: (x,y)(x,y)=(x²,y²).
from: api:047-A13 leaf:047-r13 api:047-A14 leaf:047-r14 op:rngs:Rngs.ParentMethods.ideal_monoid

### 047.powers
kind: map
statement: I^0=R, I^{n+1}=I^nI; for R commutative I^n is generated by the products of n generators; I^mI^n=I^{m+n}, I^{n+1}⊆I^n.
as-functor: Monoid morphism (ℕ,+)→(Ideal(R),·) for each I, monotone in I.
why: commutative, for the generators only: for noncommutative R the products g_1r_1g_2…r_{n−1}g_n with r_i∈R are needed too
origin: derived 047.product
compute: n-fold products of generators, C(k+n−1,n) of them for k generators
engines: Macaulay2: power (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: ^ (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl)
formal: mathlib Ideal.pow_le_pow_right
needs: 047.product
test: (x,y)²=(x²,xy,y²); not: ∩_n I^n=0 for every proper ideal (idempotent ideals in ℤ/6: (3)²=(3)).
from: api:047-A13 leaf:047-r13

### 047.colon
kind: universal
statement: For commutative R: (I:J)={r: rJ⊆I}, the right adjoint of multiplication by J: K⊆(I:J) iff KJ⊆I. (I:J)=Ann((I+J)/I), (I:J_1+J_2)=(I:J_1)∩(I:J_2).
as-functor: Functor Ideal(R)^op×Ideal(R)→Ideal(R), J↦(I:J) antitone; the internal hom of the monoidal poset.
why: none
origin: derived 047.annihilator 025.quotient
compute: (I:(f))=f^{-1}(I∩(f)); intersect over generators of J
engines: Sage: quotient (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: quotient (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Macaulay2: quotient (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: quotient (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Submodule.colon
needs: 047.annihilator 047.product 047.intersection 025.quotient
test: (12):(8)=(3) in ℤ, (x²,xy):(x)=(x,y); not: ((I:J)J)=I always (I=(2), J=(4): (1)(4)≠(2)).
from: api:047-A14 leaf:047-r14 m:rings:quotient ; survey 4.5

### 047.saturation
kind: universal
statement: (I:J^∞)=∪_n(I:J^n)={r: rJ^n⊆I for some n}; the least n with (I:J^n)=(I:J^{n+1}) when the chain stops. For J=(f): the kernel of R→(R/I)_f.
as-functor: Closure operator on Ideal(R) for fixed J finitely generated; antitone in J.
why: J finitely generated, so that the union is stable under a further colon by J; Noetherian for a least exponent: in k[t,x_1,x_2,…]/(t^i x_i : i≥1) the ideals (0:t^n) increase strictly, since x_n lies in (0:t^n) and not in (0:t^{n−1})
origin: derived 047.colon
compute: iterate colon until stable, or eliminate t from I+(tf−1)
engines: Sage: saturation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: saturation, saturation_with_index (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: saturate (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: sat (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new (iSup of Submodule.colon by powers)
needs: 047.colon 047.powers 022.principal-localization
test: (x²y,xy²):(x)^∞=(y) in ℚ[x,y] with exponent 2; not: (12):(2)^∞=(6) in ℤ (it is (3)).
from: m:rings:saturation api:047-A18 leaf:047-r18 ; survey 4.5

### 047.radical
kind: universal
statement: For R commutative √I={r: r^n∈I for some n≥1}=∩{p prime: p⊇I}; the least radical ideal containing I. √(IJ)=√(I∩J)=√I∩√J.
as-functor: Closure operator on Ideal(R), R commutative; left adjoint of including radical ideals; compatible with contraction.
why: commutative: in M_2(ℚ) nilpotents form no ideal
origin: native
compute: ℤ: product of the primes dividing n; polynomial rings over computable perfect fields: squarefree parts of univariate eliminants plus dimension reduction; positive characteristic needs p-th root extraction
engines: Sage: radical (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py), radical (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: radical (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/ToricVarieties/Subvarieties/attributes.jl) ; Macaulay2: radical (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: radical (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.radical ; Ideal.radical_eq_sInf
needs: 047.ideal 047.product
test: √(12)=(6) in ℤ, √(x²,xy)=(x); not: √(I+J)=√I+√J (I=(x), J=(x+y²): the sum of radicals is (x,y²)).
from: m:rings:radical op:rings:Rings.ParentMethods.nilradical ; survey 4.5

### 047.extension-contraction
kind: functor
statement: For φ:R→S commutative, I^e=Σφ(I)S and J^c=φ^{-1}(J); I^e⊆J iff I⊆J^c. I⊆I^{ec}, J^{ce}⊆J; I^{ece}=I^e, J^{cec}=J^c.
as-functor: Adjunction Ideal(R)⇄Ideal(S), pseudofunctorial in φ: (ψφ)_e=ψ_eφ_e. Extension preserves sums and products, contraction preserves intersections and radicals.
why: none
origin: native
compute: extension on generators; contraction ker(R→S/J)
engines: Sage: pushforward, inverse_image (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx), apply_morphism (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Oscar: preimage (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/localization_interface.jl) ; Macaulay2: preimage (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Ideal.map ; Ideal.comap ; Ideal.gc_map_comap
needs: 047.generated-by 047.sum
test: For ℤ→ℤ[i]: (2)^e=(1+i)², ((1+i))^c=(2); not: extension preserves intersections ((x)∩(y) under k[x,y]→k[t], both ↦t: (t²) against (t)).
from: api:047-A08 leaf:047-r04 api:022-A03 leaf:022-r03 m:rings:apply_morphism

### 047.contraction
kind: map
statement: J↦φ^{-1}(J) for φ:R→S; R/φ^{-1}(J)→S/J is injective; for J prime φ^{-1}(J) is prime. It is not generated by preimages of generators.
as-functor: Right adjoint of extension; restricts to Spec S→Spec R.
why: maximal ideals do not contract to maximal ones: ℤ→ℚ, (0)
origin: derived 047.extension-contraction
compute: affine algebras over a computable field: eliminate y from J+(x_i−φ(x_i)); also over ℤ
engines: Sage: inverse_image (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; Oscar: preimage (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/localization_interface.jl) ; Macaulay2: preimage (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: preimage (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.comap ; Ideal.comap_isPrime
needs: 047.extension-contraction 047.is-prime
test: For ℚ[x,z]→ℚ[y,w], x↦1+y², z↦w the contraction of (y) is (x−1); not: it is (x).
from: api:047-A17 leaf:047-r17 api:047-A16

### 047.localization-of-ideals
kind: comparison
statement: For M multiplicative, J↦J^c and I↦M^{-1}I are inverse bijections between ideals of M^{-1}R and ideals I with (I:m)=I for all m∈M. M^{-1}(−) commutes with finite sums, finite intersections, products and radicals.
as-functor: Reflective localization of the poset Ideal(R).
why: finite intersections only: for R=ℤ, M={p^k}, ∩_n(p^n)=0 localises to 0 while every M^{-1}(p^n) is ℤ[1/p]
origin: derived 047.extension-contraction 022.localization
compute: saturation by the generators of M, or by elimination
engines: Oscar: saturated_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Methods.jl)
formal: mathlib IsLocalization.map_under (every ideal of M⁻¹R is extended), IsLocalization.orderEmbedding, IsLocalization.mem_map_algebraMap_iff, IsLocalization.map_inf, IsLocalization.map_radical, Ideal.map_sup, Ideal.map_mul ; new for the bijection with the ideals satisfying (I:m)=I ; IsLocalization.orderIsoOfPrime is the bijection for primes
needs: 047.extension-contraction 022.localization 047.saturation
test: (6)ℤ[1/2] contracts to (3); not: every ideal of ℤ is contracted from ℤ[1/2].
from: api:047-A14 ; Mathlib RingTheory/Localization/Ideal

### 047.quotient-correspondence
kind: comparison
statement: K↦K/I is an isomorphism of lattices from ideals containing I to ideals of R/I, preserving prime, maximal, primary, radical; R/K≅(R/I)/(K/I).
as-functor: Natural in pairs (R,I) with surjective φ.
why: none
origin: derived 047.extension-contraction 022.quotient
compute: add generators of I to lifts
engines: Oscar: ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/MPolyQuo.jl) ; Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/quotient_ring.py)
formal: mathlib Ideal.relIsoOfSurjective ; Ideal.comap_map_of_surjective
needs: 047.extension-contraction 022.quotient
test: Ideals of ℤ/12 correspond to 6 divisors of 12; not: primes of ℤ/12 correspond to all primes of ℤ.
from: api:047-A12 leaf:047-r12 m:rings:MPolynomialIdeal_quotient ; Mathlib RingTheory/Ideal/Maps

### 047.annihilator
kind: functor
statement: For a left R-module M, Ann(M)={r: rM=0}, a two-sided ideal; for m∈M, Ann(m)={r: rm=0}, a left ideal with Rm≅R/Ann(m). For N⊆M, Ann(M)⊆Ann(N).
as-functor: Functor from the core of 025 to the discrete category of ideals; antitone on submodules and quotients of a module; not a functor on all module maps.
why: M→0→M shows no arrow Ann(M)→Ann(M') is induced by a general map
origin: native
compute: finitely presented modules over rings with computable syzygies: Ann(m)=ker(R→M), intersect over generators
engines: Macaulay2: annihilator (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: annihilator (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Singular: quotient (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Module.annihilator ; LinearMap.ker (for one element)
needs: 047.ideal 025.kernel
test: Ann(ℤ/4⊕ℤ/6)=(12); not: Ann(ℤ/2⊕ℤ/2)=(4).
from: api:047-A10 leaf:047-r10

### 047.is-finitely-generated
kind: decision
statement: I=(a_1..a_k) for some finite family. The full subposet of finitely generated ideals is closed under sums and products, not under intersections and radicals in general.
as-functor: Preserved by extension; the ideals f.g. are the compact elements of Ideal(R).
why: finite: in ℤ[x_1,x_2,…] the ideal of all variables has no finite generating set; intersections: Noetherian (coherent) rings suffice
origin: native
compute: given by data; minimal numbers of generators in the local and graded cases
engines: Sage: gens (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Macaulay2: numgens (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Submodule.FG ; IsCompactElement
needs: 047.generated-by
test: Every ideal of ℚ[x,y] is finitely generated; not: the ideal (x,x/2,x/4,…) of ℤ+xℚ[x] is.
from: api:047-A03 leaf:047-r03

### 047.is-principal
kind: decision
statement: I=(a) for some a; in a domain the generators of I≠0 form a torsor under R^×; in general any two generators divide each other.
as-functor: Subposet closed under products and extension.
why: domain for the torsor: in non-domains generators need not differ by units. I≠0: 0 is the only generator of (0), and R^× fixes it
origin: native
compute: ℤ, k[x]: gcd; number fields: class group and units; polynomial rings: factor gcd test I=(gcd) in a UFD
engines: Sage: is_principal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Hecke: is_principal_with_data (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/ClassUnitGroup.jl) ; PARI: bnfisprincipal (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Submodule.IsPrincipal
needs: 047.generated-by 022.divides
test: (4,6)⊂ℤ is principal; not: (2,1+√−5)⊂ℤ[√−5] is.
from: api:047-A06 leaf:047-r07 m:rings:is_principal m:rings:Ideal_principal m:rings:Ideal_pid

### 047.is-prime
kind: decision
statement: p≠R and ab∈p⇒a∈p or b∈p; iff R/p is a domain; iff p⊇IJ implies p⊇I or p⊇J (the definition for two-sided ideals of noncommutative R).
as-functor: Preserved by contraction; not by extension.
why: (2)⊂ℤ extends to ℤ[i] as a square
origin: native
compute: ℤ, k[x] by factoring; affine algebras over computable fields by primary decomposition or field-extension tests; maximal orders by norms
engines: Sage: is_prime (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Oscar: is_prime (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/CoveredSchemes/Morphisms/MorphismFromRationalFunctions/Methods.jl) ; Macaulay2: isPrime (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: minAssGTZ (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.IsPrime ; Ideal.Quotient.isDomain_iff_prime
needs: 047.ideal 047.product 020.is-domain
test: (x)⊂ℤ[x] is prime and not maximal; not: (x²+1)⊂F5[x] is prime.
from: api:022-A04 leaf:022-r04 api:047-A12 leaf:047-r12 api:047-A18 leaf:047-r18 m:rings:is_prime

### 047.is-maximal
kind: decision
statement: m≠R and no ideal lies strictly between; for commutative R iff R/m is a field. Every proper ideal lies in a maximal one (by the axiom of choice).
as-functor: Preserved by contraction along integral morphisms and along morphisms of finite type algebras over a field.
why: ℚ⊃ℤ: (0) is maximal in ℚ and not in ℤ
origin: native
compute: affine algebras: prime and of dimension 0; ℤ: prime number
engines: Sage: is_maximal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Hecke: is_maximal (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Order.jl)
formal: mathlib Ideal.IsMaximal ; Ideal.exists_le_maximal
needs: 047.is-prime 022.quotient 023.is-field
test: (5,x+2)⊂ℤ[x] is maximal with residue field F5; not: (x²+1)⊂ℤ[x] is maximal.
from: api:022-A04 leaf:022-r04 api:022-A10 leaf:022-r10 api:047-A12 leaf:047-r12 m:rings:is_maximal

### 047.is-primary
kind: decision
statement: q≠R and ab∈q⇒a∈q or b^n∈q; iff every zero divisor of R/q≠0 is nilpotent; then √q is prime. If √q is maximal, q is primary.
as-functor: Preserved by contraction.
why: maximal: (x²,xy) has prime radical (x) and is not primary
origin: native
compute: from the associated primes: exactly one
engines: Sage: is_primary (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Oscar: is_primary (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Macaulay2: isPrimary (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Ideal.IsPrimary, Ideal.isPrimary_iff, Submodule.isPrimary_iff_zero_divisor_quotient_imp_nilpotent_smul, Ideal.isPrime_radical, Ideal.isPrimary_of_isMaximal_radical
needs: 047.is-prime 047.radical
test: (4)⊂ℤ and (x,y²)⊂ℚ[x,y] are primary; not: (6)⊂ℤ is.
from: m:rings:is_primary

### 047.minimal-primes
kind: map
statement: Min(I)=minimal elements of {p prime: p⊇I}; √I is their intersection, and every prime over I contains one of them.
as-functor: Isomorphism-invariant; Min(M^{-1}I)={p∈Min(I): p∩M=∅}.
why: finite when R is Noetherian; in F2^ℕ the ideal 0 has infinitely many
origin: native
compute: affine algebras over computable fields: characteristic sets or GTZ; ℤ: prime divisors
engines: Sage: minimal_associated_primes (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Oscar: minimal_primes (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/Sheaves/IdealSheaves.jl) ; Macaulay2: minimalPrimes (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: minAssGTZ (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.minimalPrimes, Ideal.sInf_minimalPrimes, Ideal.exists_minimalPrimes_le
needs: 047.is-prime 047.radical
test: Min((xy))={(x),(y)}; not: Min((x²,xy)) contains (x,y).
from: m:rings:minimal_associated_primes

### 047.associated-primes
kind: map
statement: Ass(R/I)={p prime: p=Ann(a) for some a∈R/I}. For Noetherian R it is finite, nonempty if I≠R, contains Min(I), and its union is the set of zero divisors of R/I. The members outside Min(I) are the embedded primes.
as-functor: Isomorphism-invariant; Ass(M^{-1}(R/I)) is the part disjoint from M.
why: Noetherian: over a non-Noetherian ring a nonzero module may have no associated prime
origin: native
compute: from a primary decomposition, or by Ext modules
engines: Sage: associated_primes, embedded_primes (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Macaulay2: associatedPrimes (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: primary_decomposition (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Singular: minAssGTZ (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib associatedPrimes, associatedPrimes.finite, associatedPrimes.nonempty, Module.associatedPrimes.minimalPrimes_annihilator_subset_associatedPrimes, biUnion_associatedPrimes_eq_zero_divisors (for the module R/I) ; new for the name of the embedded primes
needs: 047.annihilator 047.minimal-primes
test: Ass of (x²,xy) is {(x),(x,y)} with (x,y) embedded; not: Ass depends on the choice of primary decomposition.
from: m:rings:associated_primes m:rings:embedded_primes

### 047.primary-decomposition
kind: constructor
statement: I=q_1∩…∩q_k with q_i primary; irredundant if the √q_i are distinct and no q_i can be omitted. For Noetherian R one exists for every I≠R; the primes √q_i are exactly Ass(R/I), and q_i is determined by I when √q_i is minimal. Embedded components are not determined.
as-functor: The set of irredundant decompositions is a groupoid-invariant of (R,I); the primes and isolated components are functorial for isomorphisms, the whole decomposition is a choice.
why: Noetherian: in the Boolean ring ∏_ℕF2 primary ideals are maximal with residue field F2, so a finite intersection of them has finite index and is not 0
origin: native
compute: polynomial rings over computable fields (GTZ, Shimoyama–Yokoyama), over ℤ (Oscar)
engines: Sage: primary_decomposition (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py), complete_primary_decomposition (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: primary_decomposition, equidimensional_decomposition_weak (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-ideals.jl) ; Macaulay2: primaryDecomposition (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: primdecGTZ, equidim (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Submodule.IsMinimalPrimaryDecomposition, Submodule.isLasker, Submodule.IsLasker.exists_isMinimalPrimaryDecomposition, Submodule.IsMinimalPrimaryDecomposition.image_radical_eq_associated_primes, Submodule.IsMinimalPrimaryDecomposition.comap_localized₀_eq_iInf (second uniqueness theorem)
needs: 047.is-primary 047.associated-primes 047.intersection
test: (x²,xy)=(x)∩(x²,y)=(x)∩(x²,xy,y²): the equation holds for both; not: (x²,y) is determined by the ideal.
from: m:rings:primary_decomposition m:rings:complete_primary_decomposition m:rings:equidim api:047-A18 leaf:047-r18

### 047.height
kind: map
statement: ht p=sup of lengths of prime chains ending in p=dim R_p; ht I=min over primes p⊇I; coheight dim R/I. ht I+dim R/I≤dim R, with equality for affine domains over a field and I prime.
as-functor: Monotone: I⊆J⇒ht I≤ht J.
why: equality fails for non-equidimensional rings: ℚ[x,y,z]/(xz,yz), or ℤ_(p)[x] and (px−1)
origin: derived 022.krull-dimension 022.localization-at-prime
compute: affine domains: dim R−dim R/I
engines: Oscar: codim (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Attributes.jl) ; Macaulay2: codim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: codim (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.height
needs: 022.krull-dimension 022.localization-at-prime 047.minimal-primes
test: ht(x,y)=2 in ℚ[x,y,z]; not: ht(xz,yz)=2.
from: m:rings:height api:022-A13 leaf:022-r13

### 047.coprime-and-crt
kind: universal
statement: I,J coprime iff I+J=R. R/(I∩J)→R/I×_{R/(I+J)}R/J is always an isomorphism; for pairwise coprime I_1..I_k, R/∩I_i≅ΠR/I_i and ∩I_i=ΠI_i. (a mod I, b mod J) lifts iff a−b∈I+J.
as-functor: Natural isomorphism of quotient functors on the poset.
why: finite family: ℤ→Π_pF_p is not surjective. For three ideals pairwise congruence does not suffice for lifting in general rings
origin: derived 047.sum 047.product 022.quotient 022.limit
compute: u+v=1, u∈I, v∈J from the certificate of 1; solution bu+av
engines: Sage: crt (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx), crt_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx) ; Hecke: crt (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/CRT.jl) ; PARI: idealchinese (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: ChineseRem (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Ideal.quotientInfEquivQuotientProd ; Ideal.quotientInfRingEquivPiQuotient
needs: 047.sum 047.product 047.intersection 022.quotient 022.limit
test: ℤ/12≅ℤ/3×ℤ/4 with (1,2)↦10; not: ℤ/(4)∩(6)≅ℤ/4×ℤ/6 (12 against 24 elements).
from: m:rings:crt m:rings:crt_basis ; survey 4.6

### 047.zero-locus
kind: comparison
statement: V(I)={p∈Spec R: p⊇I} and I(Z)=∩_{p∈Z}p form an antitone Galois connection; I(V(I))=√I, V(I(Z))=closure of Z in the Zariski topology. V(I+J)=V(I)∩V(J), V(IJ)=V(I)∪V(J). For R of finite type over an algebraically closed field k the same holds with k-points: I(V_k(I))=√I (Nullstellensatz).
as-functor: Equivalence between radical ideals and the opposite of closed subsets of Spec R, natural for contraction.
why: algebraically closed for k-points: (x²+1)⊂ℝ[x] has no real point and is radical
origin: derived 047.radical 022.spectrum
compute: radical and membership computations
engines: Oscar: algebraic_set (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineAlgebraicSet/Objects/Constructors.jl) ; Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib PrimeSpectrum.gc, PrimeSpectrum.vanishingIdeal_zeroLocus_eq_radical, PrimeSpectrum.zeroLocus_vanishingIdeal_eq_closure, PrimeSpectrum.zeroLocus_sup, PrimeSpectrum.zeroLocus_mul, MvPolynomial.vanishingIdeal_zeroLocus_eq_radical (polynomial ring in finitely many variables)
needs: 047.radical 022.spectrum 047.sum 047.product
test: V((12))={(2),(3)}⊂Spec ℤ; not: V(I)=V(J) implies I=J.
from: Mathlib RingTheory/Spectrum/Prime, RingTheory/Nullstellensatz

### 047.quotient-size
kind: map
statement: N(I)=|R/I| when R/I is finite; and length_R(R/I) in general. N(IJ)=N(I)N(J) for coprime I,J, and for all nonzero ideals of a Dedekind domain with finite residue fields.
as-functor: Monoid morphism (Ideals≠0,·)→(ℕ,·) in the Dedekind case.
why: finite R/I; multiplicativity fails for (x,y)²⊂F_p[x,y]: p³ against p²
origin: derived 047.cyclic-quotient 005.cardinality
compute: orders: determinant of a basis matrix; affine algebras over finite fields: q^dim
engines: Sage: norm, absolute_norm (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Hecke: norm (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl) ; PARI: idealnorm (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Ideal.absNorm ; Submodule.cardQuot
needs: 047.cyclic-quotient 047.coprime-and-crt
test: N((2+i))=5 in ℤ[i]; not: N((x,y)²)=N((x,y))² in F2[x,y].
from: m:rings:absolute_norm m:rings:norm m:rings:residue_class_degree

### 047.integral-closure-of-ideal
kind: universal
statement: Ī={r: r^n+a_1r^{n−1}+…+a_n=0 with a_i∈I^i}; an ideal with I⊆Ī⊆√I; J⊆I is a reduction if JI^n=I^{n+1} for some n, and for f.g. I in Noetherian R this means J̄=Ī.
as-functor: Closure operator; compatible with localization; persistent: φ(Ī)S⊆ the closure of φ(I)S.
why: Noetherian for the reduction criterion
origin: native
compute: integral closure of the Rees algebra R[It] in R[t]
engines: Sage: integral_closure (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Macaulay2: integralClosure (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: normalI (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new (IsIntegral of rt over the Rees algebra reesAlgebra) ; the definition in lean-categories LeanCategories/Algebra/AtiyahMacdonald/IdealIntegralClosure.lean has a_i∈I instead of a_i∈I^i and gives √I
needs: 047.powers 022.integral-closure-in 047.rees-algebra
test: The integral closure of (x²,y²) in ℚ[x,y] is (x²,xy,y²); not: (x²,y²) is integrally closed.
from: m:rings:integral_closure

### 047.rees-algebra
kind: functor
statement: R[It]=⊕I^nt^n⊆R[t]; associated graded gr_I R=⊕I^n/I^{n+1}=R[It]/I R[It]; fiber ring gr_I R⊗R/m.
as-functor: Functor from pairs (R,I) with φ(I)⊆J to graded rings.
why: none
origin: derived 047.powers 022.polynomial-ring
compute: kernel of R[T_1..T_k]→R[t], T_i↦a_it by elimination
engines: Macaulay2: reesAlgebra, associatedGradedRing (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: rees_algebra (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/ReesAlgebra.jl) ; Singular: ReesAlgebra (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib reesAlgebra ; lean-categories Ideal.AssociatedGradedRing (gr_I R with its ring structure Ideal.associatedGradedRingMul) ; new for gr_I R ≅ R[It]/I R[It], the fiber ring and the functor
needs: 047.powers 022.polynomial-ring 022.image-kernel-comparison
test: For I=(x,y)⊂ℚ[x,y], R[It]≅ℚ[x,y,T,U]/(xU−yT); not: gr_{(x)}ℚ[x]≅ℚ[x]/(x²).
from: Mathlib RingTheory/ReesAlgebra

### 047.symbolic-powers
kind: map
statement: For p prime, p^{(n)}=p^nR_p∩R, the p-primary component of p^n; for radical I in a Noetherian ring I^{(n)}=∩_{p∈Min I}(p^nR_p∩R). I^n⊆I^{(n)}.
as-functor: Decreasing multiplicative filtration: I^{(m)}I^{(n)}⊆I^{(m+n)}.
why: they differ from powers: p=ker(k[x,y,z]→k[t], (t³,t⁴,t⁵)) has p²≠p^{(2)}
origin: derived 047.localization-of-ideals 047.powers
compute: saturate I^n by an element outside the minimal primes and inside the embedded ones
engines: Oscar: saturation (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; Macaulay2: saturate (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: sat (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new (contraction of the powers of the maximal ideal of Localization.AtPrime)
needs: 047.localization-of-ideals 047.powers 047.minimal-primes
test: For I=(xy,yz,xz), xyz∈I^{(2)} and not in I²; not: I^{(2)}=I² for this I.
from: Mathlib RingTheory

### 047.maximal-avoidance
kind: theorem
statement: If I⊆p_1∪…∪p_n with all but at most two p_i prime, then I⊆p_i for some i. If p⊇I_1∩…∩I_n, p prime, then p⊇I_i for some i.
as-functor: Statement on the poset; stable under contraction.
why: finite n: with infinitely many primes the ideal (x,y)⊂k[x,y], k any field, lies in the union of its principal primes
origin: native
compute: finite search produces an element outside given primes
engines: none
formal: mathlib Ideal.subset_union_prime, Ideal.IsPrime.inf_le' (finite intersections)
needs: 047.is-prime 047.intersection
test: In ℤ, (30) is contained in none of (7),(11), and 30∉(7)∪(11); not: an ideal contained in a union of three ideals lies in one (in F2[x,y]/(x,y)², (x,y)=(x)∪(y)∪(x+y)).
from: Mathlib RingTheory/Ideal/Operations

### 047.conductor
kind: map
statement: For R⊆S, f=(R:S)={r∈R: rS⊆R}, the largest ideal of S contained in R; R is integrally closed at primes not containing f when S is its integral closure and f≠0.
as-functor: Functorial for localization when S is a finite R-module.
why: S finite: otherwise f may be 0, as for ℤ⊂ℚ
origin: derived 047.colon
compute: orders by linear algebra over ℤ; affine rings by presentations
engines: Hecke: conductor (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Order.jl) ; Macaulay2: conductor (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib conductor (the conductor of R<x> in S, an ideal of S) ; new for (R:S) of an extension and the statement on integrally closed localizations
needs: 047.colon 022.integral-closure-in
test: The conductor of ℤ[√5] in ℤ[(1+√5)/2] is (2); not: it is the unit ideal.
from: Mathlib RingTheory/Conductor

### 047.jacobian-ideal
kind: map
statement: For f∈R[x_1..x_n], (∂f/∂x_1,…,∂f/∂x_n); for I=(f_1..f_k) of codimension c in k[x_1..x_n], I+(c×c minors of the Jacobian matrix) defines the singular locus when k is perfect and I is equidimensional and radical.
as-functor: Invariant under affine coordinate changes; the ideal of I with minors is a Fitting ideal of Ω and so independent of generators.
why: perfect k: x^p−t over F_p(t) is regular with zero Jacobian; the first form without f is not independent of a unit factor of f
origin: derived polynomial-rings.partial-derivative 047.generated-by
compute: derivatives and minors
engines: Sage: jacobian_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; Macaulay2: jacobian, singularLocus (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: jacob, slocus (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; Oscar: jacobian_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly.jl)
formal: mathlib Ideal.span ; MvPolynomial.pderiv
needs: polynomial-rings.partial-derivative 047.generated-by matrices-r.matrix
test: For f=y²−x³, (∂f)=(x²,y); not: V(f,∂f) is empty for f=y²−x³.
from: m:rings:jacobian_ideal api:020-A14 leaf:020-r14
