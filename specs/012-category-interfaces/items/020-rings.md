# 020-rings: Rings
objects: associative rings with 1, not necessarily commutative: (R,+,0,−) an abelian group, (R,·,1) a monoid, · distributive on both sides. The zero ring (1=0) is an object.
morphisms: maps preserving +, · and 1
kind: chosen
paired-with: nonunital-rings (existence of a unit); functor 020.to-nonunital
equality: elements: as in the underlying set; undecidable for finitely presented rings in general. Morphisms: equality on a generating set. Subrings and two-sided ideals: mutual containment. Isomorphism: decidable for finite rings; a different question from equality of subrings or ideals.
forgets-to: 020.additive-group 020.multiplicative-monoid 020.to-semirings 020.to-nonunital 020.forget-to-sets
parallel-routes: to magmas or monoids: two functors 020.additive-group 020.multiplicative-monoid, with no invertible cell between them (020.no-additive-multiplicative-cell). To sets through either: cell 020.carrier-agreement (identity components; it is the declared cell although 020.forgetful-endotransformations shows that other invertible cells exist). To additive monoids directly or through 020.to-semirings: cell 020.carrier-agreement. To multiplicative semigroups through 020.to-nonunital or 020.multiplicative-monoid: cell 020.carrier-agreement.

### 020.hom
kind: constructor
statement: A map f:R→S with f(x+y)=f x+f y, f(xy)=f x·f y, f 1=1 is a morphism (0 and − are then preserved). Composition and equality are those of maps; f applied to a point x:1→R is f∘x.
as-functor: Hom-functor C^op×C→Set, a subfunctor of 001.hom-set on underlying sets. Forgetting to semirings is full, so ring and semiring morphisms between rings agree.
why: f 1=1 is not automatic: ℤ→ℤ×ℤ, n↦(n,0)
origin: native
compute: for R finite, or R=ℤ⟨X⟩/(relations) with S having decidable equality: check generators and relations
engines: Sage: RingHomomorphism_im_gens (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; AbstractAlgebra: hom (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/fundamental_interface.jl) ; GAP: RingHomomorphismByImages (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: map, isWellDefined (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib RingHom
needs: 001.map 001.hom-set
test: ℤ→ℤ/6, n↦n mod 6 is a morphism and sends 7 to 1; not: n↦3n from ℤ to ℤ/6 is one (it preserves + and ·, as 3·3=3, but sends 1 to 3).
from: api:020-A03 leaf:020-r03 cat:rings:Rings m:rings:RingHomomorphism m:rings:RingHomset m:rings:RingHomset_generic cap:rings.extensions-and-morphisms m:rings:hom ; survey 4.1

### 020.additive-group
kind: functor
statement: R↦(R,+), f↦f.
as-functor: Faithful, conservative functor to 088 abelian groups; preserves limits, filtered colimits and quotients by two-sided ideals; not full. Its left adjoint sends A to the tensor ring of A over ℤ.
why: not full: x↦2x is additive on ℤ and no ring morphism
origin: native
compute: computable whenever R is
engines: GAP: AdditiveGroup (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib RingHom.toAddMonoidHom ; RingCat.hasForgetToAddCommGrp
needs: 020.hom
test: The additive group of ℤ/6 is cyclic with 1 of order 6; not: the additive group distinguishes the rings ℤ/2×ℤ/2 and F2[x]/(x²).
from: api:020-A04 leaf:020-r04 ; first of the two functors to groups/monoids

### 020.multiplicative-monoid
kind: functor
statement: R↦(R,·,1), f↦f.
as-functor: Faithful, conservative functor to 012 monoids, preserving limits and filtered colimits; not full; right adjoint of the monoid ring functor 020.monoid-ring over ℤ.
why: not full: x↦x² is a monoid morphism (ℤ,·)→(ℤ,·) and not additive
origin: native
compute: computable whenever R is
engines: none
formal: mathlib RingHom.toMonoidHom
needs: 020.hom
test: The monoid of ℤ/6 has two units 1,5; not: the monoid of ℤ/6 is a group.
from: api:020-A04 leaf:020-r04 ; second of the two functors

### 020.to-semirings
kind: functor
statement: R↦R as a semiring, forgetting only that negatives exist.
as-functor: Fully faithful inclusion with left adjoint 019.ring-completion, so it preserves limits. It has no right adjoint: Hom(ℤ,G)≠∅ for every ring G, while Hom(ℤ,ℕ)=∅.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib Ring.toSemiring
needs: 020.hom 019.hom
test: Semiring morphisms ℤ→ℤ are only the identity; not: ℕ is in the image.
from: api:020-A04 leaf:020-r04

### 020.to-nonunital
kind: functor
statement: R↦R without its unit.
as-functor: Faithful, not full functor to nonunital-rings, right adjoint of nonunital-rings.unitization.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib NonAssocRing.toNonUnitalNonAssocRing (projection at the level of structures)
needs: 020.hom nonunital-rings.hom
test: Hom from ℤ to ℤ×ℤ has 1 element in rings; not: it has 1 element after forgetting units (there are 4, one for each idempotent).
from: existence against chosen unit

### 020.forget-to-sets
kind: functor
statement: R↦underlying set, f↦f.
as-functor: Faithful, conservative, monadic functor to Set; representable by ℤ[x], since Hom(ℤ[x],R)=R. Left adjoint 020.free-ring.
why: none
origin: derived 020.additive-group 088.forget-to-sets
compute: computable whenever R is
engines: none
formal: mathlib RingCat.hasForgetToSemiRingCat (one step of the chain to types)
needs: 020.additive-group
test: The underlying set of ℤ/2×ℤ/2 has 4 elements; not: a ring with 4 elements is determined by its underlying set (ℤ/4, F4, F2², F2[x]/x² are four).
from: api:020-A04 leaf:020-r04 ; the carrier functor

### 020.carrier-agreement
kind: cell
statement: For every declared composite of functors from rings to Set (through additive groups, multiplicative monoids, semirings, nonunital rings) the natural isomorphism between any two of them with identity components.
as-functor: Invertible 2-cells between parallel functors Rings→Set; pasting two of them gives a third, so with three or more routes the cells are coherent.
why: none
origin: derived 020.to-nonunital nonunital-rings.carrier-agreement
compute: identity map
engines: none
formal: new (reflexivity; both composites are definitionally the carrier)
needs: 020.additive-group 020.multiplicative-monoid 020.to-semirings 020.to-nonunital 019.carrier-agreement nonunital-rings.carrier-agreement
test: Enumerating ℤ×ℤ by the additive or by the multiplicative route gives the same nth element; not: the cell joining the routes over Set comes from a natural isomorphism of monoid-valued functors.
from: api:020-A04 leaf:020-r04 ; the cell of the ring-to-sets route

### 020.constant-one-transformation
kind: comparison
statement: The constant maps c_R:(R,+)→(R,·), x↦1, are monoid morphisms and natural in R, giving a natural transformation from additive to multiplicative monoids. c_R is invertible only for the zero ring, so it is not a comparison of routes.
as-functor: A non-invertible natural transformation between the functors Rings→Monoids given by 020.additive-group and 020.multiplicative-monoid.
why: none
origin: native
compute: constant map
engines: none
formal: new (the trivial MonoidHom from Multiplicative R)
needs: 020.additive-group 020.multiplicative-monoid
test: c_ℤ(x+y)=1=c_ℤ(x)c_ℤ(y); not: this transformation may be used as the 2-cell identifying the two routes to monoids (it would identify 2+3 with 2·3).
from: negative test for path independence

### 020.no-additive-multiplicative-cell
kind: theorem
statement: There is no natural isomorphism between the functors R↦(R,+) and R↦(R,·) from rings to magmas (hence to semigroups or monoids). Indeed (R,·) has the absorbing element 0, while (R,+) has an absorbing element only if R=0.
as-functor: Emptiness of the set of invertible 2-cells between two parallel functors.
why: evaluated at one nonzero ring, e.g. ℤ/2: (ℤ/2,+) is a group and (ℤ/2,·) is not
origin: native
compute: nothing to compute
engines: none
formal: new (from the absorbing element argument)
needs: 020.additive-group 020.multiplicative-monoid
test: (ℤ/2,+) and (ℤ/2,·) are not isomorphic; not: they are isomorphic because both have two elements.
from: forces two named functors

### 020.forgetful-endotransformations
kind: theorem
statement: Natural endomorphisms of the functor Rings→Set correspond to elements of ℤ[x], p acting by a↦p(a); the invertible ones are x↦±x+c, c∈ℤ. On commutative rings the same holds.
as-functor: End(U)≅U(ℤ[x]) by the Yoneda lemma, with composition of polynomials.
why: none
origin: native
compute: computable: substitution in ℤ[x]
engines: none
formal: new (Yoneda with Polynomial ℤ as representing object)
needs: 020.forget-to-sets 020.free-ring
test: x↦1−x is a natural involution of U; not: x↦x³ is invertible on every ring (on ℤ it misses 2).
from: shows that a route cell must be given as data

### 020.integers
kind: universal
statement: ℤ is the initial ring: exactly one morphism ℤ→R, n↦n·1. The zero ring is terminal, and a morphism 0→R exists only for R=0.
as-functor: Initial and terminal objects; the unique maps are natural in R.
why: none
origin: derived 019.naturals 019.ring-completion
compute: computable by repeated doubling in R
engines: Sage: IntegerRing_class (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx) ; SymPy: IntegerRing (https://github.com/sympy/sympy/blob/master/sympy/polys/domains/integerring.py) ; GAP: Integers (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Int.castRingHom ; CommRingCat.punitIsTerminal (terminal object, commutative case)
needs: 020.hom 019.naturals 019.ring-completion
test: The map ℤ→ℤ/5 sends −2 to 3; not: there is a morphism ℤ/5→ℤ.
from: api:020-A01 leaf:020-r01 api:020-A05 leaf:020-r05 cap:rings.integers-and-rationals-objects m:rings:IntegerRing m:rings:IntegerRing_class

### 020.numeral
kind: map
statement: For k∈ℤ the element k_R, image of k under ℤ→R; f(k_R)=k_S for every morphism f.
as-functor: Natural transformation from the constant one-point functor to the underlying-set functor; a lift of it to pointed sets 062.point.
why: none
origin: derived 020.integers 001.map
compute: computable in every computable ring
engines: none
formal: mathlib Int.cast ; map_intCast
needs: 020.integers
test: −1 in ℤ/7 equals 6; not: 2_R≠0_R in every nonzero ring (ℤ/2).
from: api:020-A01 leaf:020-r01 api:020-A05 leaf:020-r05 api:020-A10 leaf:020-r10 m:rings:one m:rings:zero

### 020.operations
kind: map
statement: add, mul:R×R→R, neg:R→R, subtraction x−y=x+(−y), powers x^k (k∈ℕ, x^0=1), finite sums and ordered finite products.
as-functor: Natural transformations U×U⇒U, U⇒U of the forgetful functor; each is the operation of the additive group or of the multiplicative monoid.
why: k∈ℕ: x^{−1} exists only for units
origin: derived 020.additive-group 020.multiplicative-monoid 019.sum-and-product
compute: part of the data of a computable ring; powers by repeated squaring
engines: Sage: is_unit (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py) ; AbstractAlgebra: powermod (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl)
formal: mathlib Ring (structure fields add, mul, neg, sub, npow)
needs: 020.additive-group 020.multiplicative-monoid 019.sum-and-product
test: In ℤ, (2−5)²=9 and 0^0=1; not: (x+y)²=x²+2xy+y² in every ring (fails for E12, E21).
from: api:020-A02 leaf:020-r02 api:020-A05 leaf:020-r05 api:020-A10 leaf:020-r10 cap:integers.arithmetic m:rings:square

### 020.characteristic
kind: map
statement: char R = the n≥0 with ker(ℤ→R)=nℤ. Equivalently the order of 1 in (R,+), read as 0 if infinite. A morphism R→S gives char S | char R.
as-functor: Functor from rings to the poset (ℕ, reverse divisibility); constant on isomorphism classes.
why: none
origin: derived 020.integers 020.kernel
compute: computable when the additive order of 1 is; not from a generic arithmetic oracle, since no finite number of tests n·1≠0 proves char 0
engines: Sage: characteristic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ring_extension.pyx) ; AbstractAlgebra: characteristic (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/NCRings.jl) ; GAP: Characteristic (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: char (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib ringChar ; CharP
needs: 020.integers 020.kernel
test: char(ℤ/4×ℤ/6)=12; not: a ring of characteristic 6 can be a domain.
from: api:020-A07 leaf:020-r07 m:rings:characteristic op:rings:Rings.ParentMethods.characteristic

### 020.is-zero-ring
kind: decision
statement: R is the zero ring iff 1=0 iff it has one element.
as-functor: Predicate; closed under morphisms out of R: R=0 and R→S imply S=0.
why: none
origin: derived 020.numeral
compute: decidable given decidable equality in R; for a presented ring it is the undecidable question 1∈(relations) in the noncommutative case
engines: Sage: is_zero (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py)
formal: mathlib subsingleton_iff_zero_eq_one
needs: 020.numeral
test: ℤ/1 is the zero ring; not: ℤ/2 is.
from: op:rings:Rings.ParentMethods.is_zero

### 020.opposite
kind: functor
statement: R^op with x·_op y=yx. Right R-modules are left R^op-modules.
as-functor: Involutive automorphism of the category, identity on underlying maps.
why: none
origin: derived 019.opposite
compute: computable whenever R is
engines: none
formal: mathlib RingHom.op ; MulOpposite
needs: 019.opposite
test: Transpose is an isomorphism M_n(R)→M_n(R^op)^op, and M_n(R)^op≅M_n(R) for commutative R; not: M_2(R)≅M_2(R)^op by the identity map.
from: convention for right modules

### 020.star-ring
kind: constructor
statement: A star ring is a ring R with an additive map a↦a* with (ab)*=b*a* and a**=a; then 1*=1. A star homomorphism is a ring homomorphism f with f(a*)=f(a)*. The map a↦a* is an isomorphism R→R^op. The selfadjoint elements {a: a*=a} form an additive subgroup, and a subring if R is commutative.
as-functor: forgetful functor to rings, faithful and not full; on commutative rings R↦(R, a*=a) is a full and faithful functor to star rings.
why: none
origin: derived 020.opposite 020.hom
compute: application of the involution
engines: none
formal: mathlib StarRing, starRingEnd
needs: 020.opposite 020.hom
test: ℂ with complex conjugation: zz*=|z|² and z+z*=2re(z); ℝ with the identity →ℂ is a star homomorphism. not: the identity of ℂ is a star homomorphism from ℂ with conjugation to ℂ with the trivial star.
from: ; lean-categories #262

### 020.centralizer
kind: constructor
statement: For A⊆R, C_R(A)={x: xa=ax ∀a∈A} is a subring; the center Z(R)=C_R(R) is a commutative subring.
as-functor: C_R is an antitone Galois self-connection on subsets. Z is functorial for surjective morphisms and isomorphisms only.
why: surjectivity: diagonal 2×2 matrices are central in themselves, not after inclusion into M_2(R)
origin: native
compute: linear algebra when R is a free module of finite rank over a computable principal ideal domain; search for finite R
engines: GAP: Centralizer, Centre (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: center (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib Subring.centralizer ; Subring.center
needs: 020.hom
test: Z(M_2(ℚ))=scalar matrices; not: Z(M_2(ℚ)) contains E11.
from: GAP ring.gd

### 020.commutator
kind: map
statement: [x,y]=xy−yx. It is biadditive, alternating and satisfies the Jacobi identity; [x,−] is a derivation of R.
as-functor: Functor from rings to Lie rings, identity on the additive group.
why: none
origin: derived 020.operations
compute: computable whenever R is
engines: Sage: bracket (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py) ; GAP: LieBracket (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Ring.lie_def
needs: 020.operations
test: [E12,E21]=E11−E22 in M_2(ℤ); not: [xy,z]=x[y,z]+[x,y]z.
from: op:rings:Rings.ParentMethods.bracket

### 020.is-commutative
kind: decision
statement: Whether xy=yx for all x,y; equivalently Z(R)=R, or commutativity on one generating set.
as-functor: Defines the full subcategory 022; stable under subrings, quotients and limits.
why: none
origin: native
compute: decidable on finitely many generators with decidable equality
engines: GAP: IsCommutative (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: is_commutative (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; Sage: is_commutative (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py)
formal: mathlib IsMulCommutative
needs: 020.centralizer
test: ℤ[ζ3] is commutative, M_2(ℤ) is not; not: every ring with 8 elements is commutative (upper triangular 2×2 matrices over F2).
from: op:commutative_rings:CommutativeRings.ParentMethods.is_commutative op:rings:Rings.ParentMethods.is_commutative m:rings:is_commutative

### 020.units
kind: functor
statement: R^×={x: ∃y xy=yx=1}, the group of units, with inclusion R^×→(R,·).
as-functor: Composite of 020.multiplicative-monoid with monoid units; functor Rings→Groups, right adjoint to the integral group ring G↦ℤ[G].
why: none
origin: derived 020.multiplicative-monoid 012.units
compute: see the unit test; the group is finite for finite R and may fail to be finitely generated
engines: GAP: Units (https://docs.gap-system.org/doc/ref/chap0.html) ; Sage: unit_group (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/integer_mod_ring.py) ; Hecke: unit_group (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/ResidueRingMultGrp.jl)
formal: mathlib Units.map
needs: 020.multiplicative-monoid 012.units
test: (ℤ/8)^×≅(ℤ/2)²; not: the functor preserves coproducts of rings (ℤ[x] and ℤ[y] have units ±1, their coproduct also, but the coproduct of the unit groups is infinite).
from: 012 supplies the group

### 020.is-unit
kind: decision
statement: Whether x∈R is a unit, and then its unique inverse x^{-1}. Left and right inverses are different conditions; if both exist they agree.
as-functor: The subfunctor R↦R^× of U; morphisms send units to units and inverses to inverses.
why: two-sidedness: for the shift on ℤ^ℕ, a left inverse exists and no right inverse
origin: derived 020.units 012.units
compute: finite rings, matrix rings over computable commutative rings (determinant), finite free algebras by linear algebra; undecidable for finitely presented rings
engines: Sage: is_unit (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/element_givaro.pyx), inverse_of_unit (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/localization.py) ; AbstractAlgebra: is_unit (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MPoly.jl), inv (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl) ; GAP: IsUnit, Inverse (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: isUnit (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib IsUnit ; Ring.inverse
needs: 020.units
test: 5 is a unit of ℤ/12 with inverse 5; not: 2 is a unit of ℤ/12.
from: api:020-A10 leaf:020-r10 op:discrete_valuation:DiscreteValuationRings.ElementMethods.is_unit op:fields:Fields.ElementMethods.is_unit op:rings:Rings.ElementMethods.is_unit op:fields:Fields.ElementMethods.inverse_of_unit op:rings:Rings.ElementMethods.inverse_of_unit m:rings:is_unit m:rings:inverse_of_unit

### 020.regular-elements
kind: decision
statement: x is left regular if xy=0⇒y=0, right regular if yx=0⇒y=0, regular if both; a zero divisor is a non-regular element. Regular elements form a submonoid.
as-functor: Not functorial for all morphisms: preserved by isomorphisms and by flat extensions.
why: ℤ→ℤ/2 sends the regular element 2 to 0
origin: native
compute: finite R; affine algebras by annihilator ideals; free modules of finite rank by determinants
engines: AbstractAlgebra: is_zero_divisor (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; GAP: IsRegular (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsRegular ; nonZeroDivisors
needs: 020.operations
test: In M_2(ℚ) regular elements are the units; not: 2 is regular in ℤ/6.
from: Mathlib Algebra/Regular

### 020.nilpotent-elements
kind: decision
statement: x is nilpotent if x^n=0 for some n≥1; the least such n is its index. If x is nilpotent, 1−x is a unit with inverse Σ_{k<n}x^k.
as-functor: Subfunctor of U; it is an ideal for commutative R and not in general.
why: in M_2(ℤ), E12+E21 is not nilpotent although both summands are
origin: native
compute: finite R: powers up to |R|; affine algebras: radical membership; matrices of size n over a reduced commutative ring: x^n=0
engines: AbstractAlgebra: is_nilpotent (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MPoly.jl)
formal: mathlib IsNilpotent
needs: 020.operations
test: 6 is nilpotent of index 2 in ℤ/12 (36≡0); not: 4 is nilpotent in ℤ/12 (4²=4).
from: m:rings:is_nilpotent

### 020.idempotents
kind: decision
statement: e²=e. Central idempotents form a Boolean algebra with meet ef and join e+f−ef; e and 1−e are orthogonal. Idempotents correspond to morphisms ℤ×ℤ→R sending (1,0) to e.
as-functor: The representable functor Hom(ℤ×ℤ,−); central idempotents are functorial for surjective morphisms and for commutative rings.
why: none
origin: native
compute: finite R; affine commutative algebras by primary decomposition; finite-dimensional algebras by splitting the center
engines: GAP: Idempotents, CentralIdempotentsOfAlgebra (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: central_primitive_idempotents (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; Sage: central_orthogonal_idempotents (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/finite_dimensional_semisimple_algebras_with_basis.py)
formal: mathlib IsIdempotentElem (the predicate) ; new for the Boolean algebra of central idempotents and the maps from ℤ×ℤ
needs: 020.operations 020.centralizer
test: ℤ/6 has the idempotents 0,1,3,4; not: ℤ/4 has an idempotent other than 0,1.
from: Mathlib Algebra/Ring/Idempotent

### 020.product-decomposition
kind: theorem
statement: For a finite complete family of orthogonal central idempotents e_1+…+e_n=1, R≅ΠRe_i by x↦(xe_i); every isomorphism R≅ΠR_i over a finite index set arises from exactly one such family.
as-functor: Equivalence between finite product decompositions of R and finite partitions of 1 in its Boolean algebra of central idempotents.
why: finite: for the infinite product F2^ℕ the idempotents δ_i have no sum. Decomposition into indecomposables needs a chain condition
origin: native
compute: from the central idempotents
engines: Hecke: decompose (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Decompose.jl) ; GAP: DirectSumDecomposition (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib CompleteOrthogonalIdempotents.ringEquivOfIsMulCentral ; new for the uniqueness of the family
needs: 020.idempotents 020.limit 020.quotient
test: ℤ/12≅ℤ/3×ℤ/4 with idempotents 4 and 9; not: ℤ/9≅ℤ/3×ℤ/3.
from: Chinese remainder decomposition

### 020.limit
kind: universal
statement: Every small diagram has a limit: the limit of underlying sets with componentwise operations and unit; projections are morphisms and a cone has a unique mediator. Covers products, equalizers {x:f x=g x}, pullbacks R×_T S, inverse limits.
as-functor: Limit functor; created by 020.forget-to-sets and preserved by every functor named in forgets-to.
why: none
origin: derived 020.to-semirings 019.limit
compute: componentwise for finite products; equalizers and pullbacks of infinite rings give elementwise arithmetic with decidable membership, generators only by structure-specific algorithms
engines: GAP: DirectProduct (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: direct_product (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/StructureConstantAlgebra.jl)
formal: mathlib Pi.ring ; RingHom.eqLocus ; RingCat.hasLimitsOfSize
needs: 019.limit 020.to-semirings
test: The pullback of ℤ→ℤ/2←ℤ is {(a,b):a≡b mod 2}, containing (1,3); not: ℤ×ℤ is the coproduct of ℤ and ℤ.
from: api:020-A08 leaf:020-r08 ; survey 4.6

### 020.subring-generated
kind: universal
statement: For A⊆R the least subring ℤ⟨A⟩ containing A: the image of the free ring on A; finite ℤ-combinations of words in A. It contains the prime subring, the image of ℤ.
as-functor: Closure operator on subsets of R, left adjoint to the inclusion of subrings into subsets; f(ℤ⟨A⟩)=ℤ⟨f A⟩ for every morphism f.
why: none
origin: native
compute: finite R by saturation; R finitely generated over ℤ as a module by Hermite forms; membership in commutative affine algebras by elimination
engines: GAP: Subring, RingWithOneByGenerators, ClosureRing (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: subring (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Subring.closure
needs: 020.operations 020.free-ring 020.image
test: In ℚ the subring generated by 1/2 contains 3/8; not: it contains 1/3.
from: api:020-A08 leaf:020-r08

### 020.image
kind: universal
statement: im f={f x} is a subring of S and f factors as R↠im f↪S; a factorisation of f through a subring T of S factors im f⊆T.
as-functor: The (surjective, injective) factorisation system on rings.
why: none
origin: derived 020.forget-to-sets 001.image
compute: generated by images of generators; membership as for generated subrings
engines: GAP: Image (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: subalgebraBasis (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib RingHom.range ; RingHom.rangeRestrict
needs: 020.forget-to-sets
test: The image of ℤ[x]→ℂ, x↦i is ℤ[i]; not: im f is an ideal of S.
from: api:020-A08 leaf:020-r08 ; survey 4.5

### 020.two-sided-ideal
kind: constructor
statement: A two-sided ideal I◁R: an additive subgroup with RIR⊆I. The ideal generated by A⊆R is the set of finite sums Σr_i a_i s_i; zero ideal (0), unit ideal R, principal ideal (a)=RaR.
as-functor: Ideals form a complete modular lattice Id(R); the generated ideal is left adjoint to the inclusion into subsets; f:R→S gives f^{-1}:Id(S)→Id(R) with left adjoint extension.
why: none
origin: native
compute: finite R; finitely generated ℤ- or k-modules by linear algebra; free algebras: membership undecidable, noncommutative Gröbner bases may not terminate
engines: Sage: Ideal_nc (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/noncommutative_ideals.pyx) ; GAP: TwoSidedIdealByGenerators (https://docs.gap-system.org/doc/ref/chap0.html) ; AbstractAlgebra: ideal (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Ideal.jl)
formal: mathlib TwoSidedIdeal ; TwoSidedIdeal.span
needs: 020.operations nonunital-rings.ideal
test: In M_2(ℤ) the ideal generated by 2E11 is M_2(2ℤ); not: it equals the left ideal M_2(ℤ)·2E11.
from: cat:ring_ideals:RingIdeals op:rings:Rings.ParentMethods.ideal op:rings:Rings.ParentMethods.unit_ideal op:ring_ideals:RingIdeals.super_categories

### 020.two-sided-ideal-arithmetic
kind: map
statement: On two-sided ideals: sum (join), intersection (meet), product IJ={finite sums xy}, making Id(R) an ordered monoid with unit R; IJ⊆I∩J.
as-functor: Id: Rings^op→Posets by preimage; by extension a functor to ordered monoids for surjective morphisms.
why: surjectivity: in general only (IJ)^e⊆I^eJ^e for extension; for k[x]→k⟨x,y⟩, I=J=(x), the element xyx lies in I^eJ^e and not in the ideal of x²
origin: native
compute: on finite generating sets over computable Noetherian-like rings; generators of IJ in the noncommutative case need the middle factor: IJ=Σ R a_i R b_j R
engines: GAP: ProductSpace, Intersection (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: intersect (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Ideal.jl)
formal: mathlib TwoSidedIdeal (complete lattice instance) ; new for the product and the ordered monoid
needs: 020.two-sided-ideal
test: In ℤ: (4)(6)=(24), (4)∩(6)=(12), (4)+(6)=(2); not: IJ=JI for all two-sided ideals (upper triangular matrices, I=matrices with zero second row, J=with zero first column).
from: ideal monoid of a ring

### 020.kernel
kind: universal
statement: ker f={x:f x=0} is a two-sided ideal, the preimage of (0). It is not a kernel in the category of rings, which has no zero morphisms; it is the kernel after 020.to-nonunital, and the kernel pair is R×_S R.
as-functor: Functor from arrows of rings to pairs (R,I).
why: none
origin: derived 020.to-nonunital nonunital-rings.kernel
compute: finite R; morphisms of affine algebras by elimination; ℤ-finite rings by Hermite form
engines: Sage: kernel (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; Macaulay2: ker (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/ProjectiveSchemes/Morphisms/Types.jl) ; GAP: KernelOfAdditiveGeneralMapping (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib RingHom.ker ; TwoSidedIdeal.ker
needs: 020.two-sided-ideal nonunital-rings.kernel 020.to-nonunital
test: ker(ℤ→ℤ/6)=6ℤ; not: ker f is a subring (it contains 1 only for S=0).
from: api:020-A06 leaf:020-r06 api:020-A08 leaf:020-r08 m:rings:kernel

### 020.quotient
kind: universal
statement: For I◁R the ring R/I with surjective π:R→R/I, ker π=I. Every g:R→S with g(I)=0 factors uniquely as h∘π. A morphism of pairs f:(R,I)→(S,J), f(I)⊆J, induces R/I→S/J. Every congruence on a ring comes from exactly one ideal.
as-functor: Left adjoint of R↦(R,0), from pairs (ring, ideal) to rings.
why: none
origin: native
compute: needs a normal form or a membership test for I; undecidable equality for general finitely presented noncommutative rings
engines: Sage: quo, quotient_ring (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py), QuotientRing_nc (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/quotient_ring.py) ; GAP: NaturalHomomorphismByIdeal (https://docs.gap-system.org/doc/ref/chap0.html) ; AbstractAlgebra: quo (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/QuotientModule.jl)
formal: mathlib TwoSidedIdeal.ringCon, TwoSidedIdeal.orderIsoRingCon, RingCon.Quotient, RingCon.lift
needs: 020.two-sided-ideal 069.quotient
test: M_2(ℤ)/M_2(2ℤ)≅M_2(F2), 16 elements; not: ℤ→ℤ/6 factors ℤ→ℤ/4.
from: api:020-A06 leaf:020-r06 api:020-A08 leaf:020-r08 api:020-A10 leaf:020-r10 op:rings:Rings.ParentMethods.quo op:rings:Rings.ParentMethods.quotient op:rings:Rings.ParentMethods.quotient_ring m:rings:QuotientRing_nc m:rings:RingHomomorphism_cover m:rings:RingHomomorphism_from_quotient m:rings:morphism_from_cover m:rings:RingHomset_quo_ring

### 020.first-isomorphism
kind: comparison
statement: f:R→S induces an isomorphism R/ker f→im f. Ideals of R/I correspond to ideals of R containing I, and (R/I)/(J/I)≅R/J.
as-functor: Natural isomorphism between two functors on the arrow category of rings.
why: none
origin: derived 020.quotient 020.image
compute: both directions computable from f and a section on im f
engines: none
formal: mathlib RingHom.quotientKerEquivRange ; new for the correspondence of two-sided ideals of R/I ; DoubleQuot.quotQuotEquivQuotSup is the commutative case of the third isomorphism
needs: 020.quotient 020.image 020.kernel
test: ℤ[x]/(x²+1)≅ℤ[i] by x↦i; not: ℤ[x]/(x²+1)≅ℤ×ℤ.
from: api:020-A08 leaf:020-r08

### 020.colimit
kind: universal
statement: All small colimits exist. The coproduct is the free product R*S (words alternating in R and S modulo ℤ·1 and linearity); the coequalizer of f,g:R→S is S/(f(x)−g(x)); the pushout is their combination; filtered colimits are computed on underlying sets.
as-functor: Colimit functor, left adjoint of the constant diagram.
why: none
origin: native
compute: presentations of the colimit from presentations; equality in it undecidable in general, computable for free products of free modules with bases containing 1
engines: AbstractAlgebra: free_associative_algebra (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/FreeAssociativeAlgebra.jl)
formal: mathlib LinearAlgebra.FreeProduct ; Monoid.Coprod (the analogue for monoids)
needs: 020.quotient 020.free-ring
test: ℤ[x]*ℤ[y]=ℤ⟨x,y⟩ where xy≠yx; not: the coproduct of ℤ/2 and ℤ/3 is nonzero.
from: Mathlib LinearAlgebra/FreeProduct

### 020.abelianization
kind: functor
statement: R^c=R/(xy−yx : x,y∈R) with R→R^c universal among morphisms to commutative rings.
as-functor: Left adjoint of the inclusion 022.to-rings.
why: none
origin: derived 020.commutator 020.quotient
compute: presentation computable; for finite R explicit
engines: AbstractAlgebra: quo (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/QuotientModule.jl)
formal: mathlib RingQuot, RingQuot.lift (with the relation xy ~ yx) ; new for the commutative ring structure
needs: 020.commutator 020.quotient
test: The abelianization of ℤ⟨x,y⟩ is ℤ[x,y]; not: the abelianization of M_2(ℤ) is nonzero.
from: reflective subcategory

### 020.injective-surjective
kind: decision
statement: f is injective iff ker f=0 iff f is a monomorphism of rings. f surjective implies epimorphism, not conversely.
as-functor: Two classes of morphisms closed under composition; injective ones are stable under pullback, surjective ones under pushout.
why: ℤ→ℚ is an epimorphism and not surjective
origin: native
compute: injectivity from the kernel; surjectivity by testing generators of S in im f
engines: Sage: is_surjective (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx), is_injective (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py) ; Macaulay2: isInjective, isSurjective (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: is_injective (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/homomorphisms.jl) ; GAP: IsInjective, IsSurjective (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib RingHom.injective_iff_ker_eq_bot
needs: 020.kernel 020.image
test: ℤ[x]→ℤ, x↦2 is surjective and not injective; not: ℤ→ℚ is surjective.
from: op:rings:Rings.MorphismMethods.is_injective m:rings:is_injective m:rings:is_surjective op:rings:Rings.ParentMethods.is_subring

### 020.epimorphism
kind: decision
statement: f:R→S is an epimorphism iff 1⊗s=s⊗1 in S⊗_R S for all s∈S, iff multiplication S⊗_R S→S is an isomorphism. Localizations and surjections are epimorphisms.
as-functor: Class of morphisms closed under composition and pushout.
why: none
origin: native
compute: for commutative finitely generated algebras by ideal membership on generators of S
engines: none
formal: mathlib Algebra.isEpi_iff_forall_one_tmul_eq, Algebra.isEpi_of_surjective_algebraMap (R commutative, S an R-algebra), CommRingCat.epi_iff_epi, IsLocalization.epi (both commutative) ; new for noncommutative R
needs: 020.hom 025.tensor
test: ℤ→ℤ[1/2] is an epimorphism; not: ℤ→ℤ[i] is one (two morphisms ℤ[i]→ℂ agree on ℤ).
from: Mathlib RingTheory/TensorProduct/IsEpi

### 020.inverse-morphism
kind: decision
statement: f is an isomorphism iff bijective; then f^{-1} is a morphism. A section of f is a morphism s with fs=1; a set-theoretic lift of f is a function λ:S→R with fλ=1, not a morphism in general.
as-functor: The core of the category; isomorphism is preserved by every functor. A set-theoretic lift is chosen data without functoriality.
why: none
origin: native
compute: inverse on generators by solving f(x)=s; decidable for affine algebras over a field and for finite rings
engines: Sage: inverse, is_invertible, lift (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; Macaulay2: inverse (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: inv (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubQuoHom.jl)
formal: mathlib RingEquiv.ofBijective
needs: 020.injective-surjective
test: x↦x+1 on ℤ[x] has inverse x↦x−1; not: x↦2x on ℤ[x] is an isomorphism.
from: m:rings:inverse m:rings:is_invertible m:rings:lift m:rings:RingMap_lift m:rings:lifting_map m:rings:section m:rings:retract m:rings:RingMap

### 020.preimage-pushforward
kind: functor
statement: For f:R→S, I◁R and J◁S: f^{-1}(J)◁R contains ker f; the ideal S f(I) S generated by f(I); S f(I) S⊆J iff I⊆f^{-1}(J). For surjective f, f(I) is already an ideal.
as-functor: Adjoint pair of monotone maps Id(R)⇄Id(S), pseudofunctorial in f.
why: surjectivity: the image of 2ℤ in ℚ is no ideal of ℚ
origin: derived 020.two-sided-ideal 020.kernel 020.quotient
compute: f^{-1}(J)=ker(R→S/J)
engines: Sage: inverse_image, pushforward (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; Macaulay2: preimage (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: preimage (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/group_characters.jl)
formal: mathlib TwoSidedIdeal.comap ; TwoSidedIdeal.map
needs: 020.two-sided-ideal 020.kernel 020.quotient
test: For ℤ→ℤ[i] the preimage of (1+i) is 2ℤ; not: the ideal generated by the image of the preimage of J is always J ((1+i)⊋(2)).
from: m:rings:inverse_image m:rings:pushforward

### 020.free-ring
kind: universal
statement: ℤ⟨X⟩ for a set X: the ring of finite ℤ-combinations of words in X; every map X→R extends uniquely to a morphism, x_1…x_k↦product.
as-functor: Left adjoint of 020.forget-to-sets; the composite of the free monoid functor and the monoid ring.
why: none
origin: derived 012.free-monoid 020.monoid-ring
compute: for any X with decidable equality; normal form by words
engines: AbstractAlgebra: free_associative_algebra (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/FreeAssociativeAlgebra.jl) ; GAP: FreeAssociativeAlgebraWithOne (https://docs.gap-system.org/doc/ref/chap0.html) ; Sage: FreeAlgebra_generic (https://github.com/sagemath/sage/blob/10.9/src/sage/algebras/free_algebra.py)
formal: mathlib FreeAlgebra.lift ; FreeRing
needs: 012.free-monoid 020.monoid-ring
test: (x+y)²=x²+xy+yx+y² has 4 terms in ℤ⟨x,y⟩; not: xy=yx there.
from: Mathlib Algebra/FreeAlgebra

### 020.presented-ring
kind: constructor
statement: For a set X and P⊆ℤ⟨X⟩, the ring ℤ⟨X | P⟩=ℤ⟨X⟩/(P). A morphism to S is the same as a map b:X→S with p(b)=0 for all p∈P. Every ring has such a presentation.
as-functor: Functor from presentations; the hom bijection is natural in S.
why: none
origin: derived 020.free-ring 020.quotient
compute: hom test for finite P with decidable equality in S; equality of elements undecidable already for finite X,P (word problem for semigroups)
engines: Sage: RingHomomorphism_im_gens (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; GAP: RingHomomorphismByImages (https://docs.gap-system.org/doc/ref/chap0.html) ; AbstractAlgebra: hom (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/fundamental_interface.jl) ; Macaulay2: isWellDefined (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib RingQuot.liftAlgHom
needs: 020.free-ring 020.quotient 020.hom
test: ℤ⟨x | x²+1⟩→ℂ with x↦i exists; not: x↦1 defines a morphism to ℂ.
from: m:rings:RingHomomorphism_im_gens m:rings:im_gens m:rings:RingHomomorphism_from_base m:rings:base_map m:rings:underlying_map m:rings:natural_map ; survey 4.1

### 020.monoid-ring
kind: functor
statement: R[M]: finitely supported functions M→R with convolution, with morphisms R→R[M] and M→(R[M],·) having commuting images; universal among pairs (f:R→S, g:M→(S,·)) with f(r)g(m)=g(m)f(r).
as-functor: Functor Rings×Monoids→Rings; ℤ[−] is left adjoint to 020.multiplicative-monoid, and on groups to 020.units.
why: finite support as for the convolution sum
origin: derived 019.monoid-semiring
compute: computable for M with decidable equality and computable R
engines: GAP: GroupRing, FreeMagmaRing (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: group_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgGrp.jl)
formal: mathlib MonoidAlgebra ; MonoidAlgebra.liftNCRingHom
needs: 019.monoid-semiring 020.multiplicative-monoid
test: In ℤ[C2]=ℤ[g]/(g²−1), (1+g)²=2(1+g); not: ℤ[C2] is a domain ((1+g)(1−g)=0).
from: Mathlib Algebra/MonoidAlgebra

### 020.endomorphism-ring
kind: functor
statement: For an abelian group A, End(A) with pointwise sum and composition; a morphism R→End(A) is a left R-module structure on A.
as-functor: Functor from the core of abelian groups to rings; not functorial for all maps.
why: a map A→B carries no map End(A)→End(B), e.g. ℤ→0→ℤ
origin: native
compute: A finitely generated: block matrices modulo relations
engines: GAP: AutomorphismGroup (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: endomorphism_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/Morphisms.jl)
formal: mathlib Module.toAddMonoidEnd
needs: 020.hom 025.from-action
test: End(ℤ)=ℤ and End((ℤ/2)²)=M_2(F2) has 16 elements; not: End(ℤ⊕ℤ) is commutative.
from: module structures as ring morphisms

### 020.matrix-ring
kind: functor
statement: M_n(R), n∈ℕ, with (AB)_{ij}=Σ_k A_{ik}B_{kj}; scalars and coefficient morphisms act entrywise. M_1(R)=R, M_0(R)=0, M_m(M_n(R))≅M_{mn}(R).
as-functor: Functor Rings→Rings for each n; the matrix is an element of a ring here, not a map of modules.
why: n finite for the sum over k; column-finite arrays for infinite index sets
origin: derived 019.matrix-semiring
compute: computable from R
engines: Sage: MatrixSpace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py) ; AbstractAlgebra: matrix_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MatRing.jl) ; GAP: FullMatrixAlgebra (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Matrix.instRing ; RingHom.mapMatrix
needs: 019.matrix-semiring 020.hom
test: E12·E21=E11, E21·E12=E22; not: M_2(ℤ)≅ℤ⁴ as rings (the first has nilpotents).
from: api:020-A09 leaf:020-r09 api:020-A10 leaf:020-r10 ; the matrix construction of rings

### 020.matrix-ring-as-endomorphisms
kind: comparison
statement: With matrices acting on columns, M_n(R)≅End of the right R-module R^n by A↦(v↦Av), a ring isomorphism. For left modules, End_R(R^n)≅M_n(R^op) as columns, and ≅M_n(R)^op acting on rows. For commutative R, det, trace and characteristic polynomial of the endomorphism equal those of the matrix.
as-functor: Natural in R along coefficient morphisms; on the module side it needs the chosen standard basis.
why: commutativity for det; the chosen basis because an abstract free module has no preferred isomorphism
origin: derived matrices-r.to-modules 020.matrix-ring 056.coordinates
compute: identity on entries
engines: none
formal: mathlib LinearMap.toMatrixAlgEquiv ; Matrix.toLinearMapRight'
needs: 020.matrix-ring 020.opposite matrices-r.matrix matrices-r.to-modules 054.basis 056.coordinates
test: For commutative R and n=2 the operator of [[0,1],[0,0]] sends e2 to e1; not: over noncommutative R, v↦Av is linear for the left action on columns.
from: api:020-A11 leaf:020-r11

### 020.matrix-ideals
kind: theorem
statement: I↦M_n(I) is an isomorphism of lattices from two-sided ideals of R to those of M_n(R), n≥1, and M_n(R)/M_n(I)≅M_n(R/I). The center of M_n(R) is Z(R)·1.
as-functor: Natural isomorphism of functors to complete lattices.
why: n≥1: M_0(R)=0 has one ideal
origin: native
compute: apply entrywise
engines: none
formal: mathlib TwoSidedIdeal.orderIsoMatrix ; TwoSidedIdeal.matrix
needs: 020.matrix-ring 020.two-sided-ideal 020.centralizer
test: M_2(ℚ) has exactly two two-sided ideals; not: it has two left ideals.
from: Mathlib LinearAlgebra/Matrix/Ideal

### 020.corner-ring
kind: constructor
statement: For e=e², eRe is a ring with unit e; if ReR=R, R and eRe have equivalent module categories.
as-functor: Functor from pairs (R,e) with maps preserving e.
why: none
origin: native
compute: computable from R and e; generators e r e
engines: none
formal: mathlib IsIdempotentElem.Corner, instRingCorner ; new for the equivalence of module categories when ReR=R ; IsMoritaEquivalent.matrix is the case of matrix rings
needs: 020.idempotents
test: E11 M_2(R) E11≅R; not: eRe is a subring of R (its unit is e).
from: Mathlib Algebra/Ring/Idempotent

### 020.jacobson-radical
kind: constructor
statement: J(R)=intersection of the maximal left ideals = {x: 1−rx is a unit for all r} = intersection of the maximal right ideals; a two-sided ideal, J(R/J(R))=0.
as-functor: Functorial for surjective morphisms: f(J(R))⊆J(S). J(M_n(R))=M_n(J(R)).
why: surjective: ℤ_(2)→ℚ sends 2 to a unit
origin: native
compute: finite rings; finite-dimensional algebras over perfect fields by trace forms; commutative affine algebras over a field: equals the nilradical
engines: GAP: RadicalOfAlgebra (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: radical (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/radical.jl)
formal: mathlib Ring.jacobson, Ring.jacobson_eq_sInf_isMaximal, Ideal.mem_jacobson_iff (left inverses), Ring.jacobson_quotient_jacobson, TwoSidedIdeal.jacobson_matrix ; new for the maximal right ideals and the units 1−rx
needs: 020.two-sided-ideal 020.is-unit
test: J(ℤ/12)=6ℤ/12ℤ; not: J(ℤ)≠0.
from: Mathlib RingTheory/Jacobson/Radical

### 020.prime-ideal
kind: decision
statement: A two-sided ideal P≠R is prime if IJ⊆P implies I⊆P or J⊆P for two-sided ideals I,J, equivalently aRb⊆P implies a∈P or b∈P. N is semiprime if aRa⊆N implies a∈N, equivalently N is an intersection of primes (R being the empty one). The prime radical is the intersection of all primes, a nil ideal inside J(R). P is completely prime if R/P is a domain.
as-functor: Preimages of primes under surjective morphisms are prime; Spec is no functor on all morphisms. Primes of M_n(R), n≥1, are the M_n(P).
why: surjective: for the diagonal k×k→M_2(k) the preimage of the prime 0 is 0, not prime in k×k
origin: native
compute: Artinian R, e.g. finite rings: the primes are the maximal two-sided ideals, read off the simple factors of R/J(R)
engines: none
formal: new (Mathlib's Ideal.IsPrime is the condition ab∈P)
needs: 020.two-sided-ideal-arithmetic 020.jacobson-radical 020.is-domain
test: 0 is prime in M_2(ℚ); not: every prime of M_2(ℚ) is completely prime.
from: Lam, A First Course in Noncommutative Rings, section 10

### 020.is-domain
kind: decision
statement: R is a domain if R≠0 and xy=0 implies x=0 or y=0. The full subcategory of domains contains 070 division rings and, in 022, the integral domains.
as-functor: Isomorphism-invariant predicate; inherited by nonzero subrings, not by products or quotients.
why: none
origin: native
compute: finite R (then R is a finite field); commutative affine algebras: primality of the ideal
engines: AbstractAlgebra: is_domain_type (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Rings.jl) ; Sage: Domains (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/domains.py)
formal: mathlib IsDomain
needs: 020.regular-elements
test: ℤ⟨x,y⟩ is a noncommutative domain; not: M_2(ℤ) is a domain.
from: cat:domains:Domains op:rings:Rings.SubcategoryMethods.NoZeroDivisors op:domains:Domains.super_categories

### 020.ore-localization
kind: universal
statement: S⊆R multiplicative is a left Ore set if for r∈R,s∈S there are r',s' with s'r=r's, and left reversible if rs=0 implies s'r=0. Then S^{-1}R={s^{-1}r} with R→S^{-1}R universal among morphisms sending S to units. A domain with R∖0 left Ore embeds in a division ring of left fractions.
as-functor: Functor from triples (R,S) with maps sending S into S'; equals the universal inverting ring, which exists for every S by presentation.
why: Ore condition: in ℤ⟨x,y⟩ no nonzero common left multiples of x and y exist, and the universal inverting ring has no form s^{-1}r
origin: native
compute: computable with an algorithm for common multiples, e.g. skew polynomial rings over fields
engines: Oscar: localization (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/localization_interface.jl)
formal: mathlib OreLocalization.OreSet, OreLocalization, OreLocalization.universalHom, OreLocalization.instDivisionRingNonZeroDivisors ; new for the universal inverting ring of an arbitrary S
needs: 020.regular-elements 020.quotient 070.hom
test: For D=ℚ[t][∂;d/dt], ∂^{-1}t is a well-defined fraction; not: every domain satisfies the Ore condition.
from: m:rings:QuotientRing_nc ; Mathlib RingTheory/OreLocalization

### 020.skew-polynomial-ring
kind: constructor
statement: For σ∈End(R) and a left σ-derivation δ (δ(ab)=σ(a)δ(b)+δ(a)b), R[x;σ,δ] is the free left R-module on 1,x,x²,… with xa=σ(a)x+δ(a); universal among morphisms f:R→S with s∈S satisfying s f(a)=f(σa)s+f(δa).
as-functor: Functor from triples (R,σ,δ) with compatible morphisms.
why: none
origin: native
compute: computable from R,σ,δ; right division f=qg+r for g with invertible leading coefficient; so over a division ring every left ideal is principal
engines: Sage: OrePolynomialRing (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/ore_polynomial_ring.py) ; Oscar: weyl_algebra (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/PBWAlgebra.jl) ; Macaulay2: WeylAlgebra option of polynomial rings (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib SkewPolynomial, SkewPolynomial.X_mul (δ=0, σ given as an action of Multiplicative ℕ) ; new for δ≠0 and the universal property
needs: 020.hom 020.derivation
test: In the Weyl algebra ℚ[t][∂], ∂t−t∂=1; not: degrees add in R[x;σ] for every R (R with zero divisors, or σ not injective).
from: Sage ore_polynomial_ring

### 020.derivation
kind: constructor
statement: For a ring R, an R-bimodule M and σ,τ∈End(R): additive d:R→M with d(xy)=σ(x)d(y)+d(x)τ(y). They form an abelian group Der(R,M); inner ones are x↦σ(x)m−mτ(x). For M=R, σ=τ=1 the commutator of derivations is a derivation, and constants {x:dx=0} form a subring.
as-functor: Der(R,−): bimodules→abelian groups, representable by the kernel of R⊗_ℤ R→R when σ=τ=1.
why: untwisted for the bracket: [d,d'] of twisted derivations need not be twisted by the same σ
origin: native
compute: determined by values on generators subject to relations: linear conditions over the center
engines: Sage: RingDerivationModule, RingDerivation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/derivation.py) ; GAP: Derivations (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Derivation (commutative case)
needs: 020.hom 020.commutator
test: d/dx on ℤ[x] sends x³ to 3x²; not: x↦x² on ℤ[x] is a derivation.
from: cap:rings.derivations

### 020.is-simple
kind: decision
statement: R≠0 and its only two-sided ideals are 0 and R.
as-functor: Isomorphism-invariant predicate; M_n(R) is simple iff R is (n≥1); the center of a simple ring is a field.
why: none
origin: native
compute: finite rings; finite-dimensional algebras by the center and radical
engines: GAP: IsSimpleAlgebra (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: is_simple (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib IsSimpleRing, IsSimpleRing.matrix, IsSimpleRing.isField_center
needs: 020.two-sided-ideal
test: M_2(ℚ) is simple; not: ℤ/4 is simple.
from: Mathlib RingTheory/SimpleRing

### 020.semisimple-decomposition
kind: theorem
statement: R is semisimple if the left module R is a sum of simple submodules; equivalently left Artinian with J(R)=0. Then R≅ΠM_{n_i}(D_i), a finite product with D_i division rings; the pairs (n_i,D_i) are unique up to order and isomorphism.
as-functor: Groupoid statement: isomorphisms of semisimple rings permute the factors.
why: J(R)=0 alone does not suffice: ℤ has J=0 and is not semisimple
origin: native
compute: finite-dimensional algebras over ℚ, number fields, finite fields: split the center, then find D_i by maximal orders or norm equations
engines: Hecke: decompose, components (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Decompose.jl) ; GAP: DirectSumDecomposition (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsSemisimpleRing, isSemisimpleRing_iff_pi_matrix_divisionRing, IsArtinianRing.isSemisimpleRing_iff_jacobson ; new for the uniqueness of the pairs (n_i,D_i)
needs: 020.jacobson-radical 020.product-decomposition 020.matrix-ring 070.hom
test: ℚ[S3]≅ℚ×ℚ×M_2(ℚ); not: F3[S3] is semisimple.
from: Mathlib RingTheory/SimpleModule/WedderburnArtin

### 020.chain-conditions
kind: decision
statement: Left (right) Noetherian: every left (right) ideal is finitely generated, equivalently ascending chains stabilise; left Artinian: descending chains stabilise. Left Artinian implies left Noetherian (unital rings). The commutative case is the category noetherian-rings.
as-functor: Predicates invariant under isomorphism, inherited by quotients and M_n; not by subrings.
why: unit: the additive Prüfer group with zero multiplication is Artinian and not Noetherian
origin: native
compute: not decidable from an arbitrary presentation; known for finite rings, ℤ-finite rings, iterated skew polynomial rings over Noetherian rings with σ bijective
engines: Sage: is_noetherian (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/noetherian_rings.py) ; AbstractAlgebra: is_noetherian (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Module.jl)
formal: mathlib IsNoetherianRing, IsArtinianRing (left ideals; the right conditions are those of the opposite ring), instIsNoetherianRingOfIsArtinianRing, instIsNoetherianRingMatrix
needs: 020.quotient
test: The ring [[ℤ,ℚ],[0,ℚ]] is right Noetherian and not left Noetherian; not: every subring of a Noetherian ring is Noetherian (k[x,xy,xy²,…]⊂k[x,y]).
from: one-sided conditions differ

### 020.finite-ring-from-table
kind: constructor
statement: From a finite abelian group ⊕ℤ/d_i with generators e_i and structure constants e_i e_j=Σc_{ijk}e_k satisfying d_i c_{ijk}≡0≡d_j c_{ijk} mod d_k and associativity, the unique ring (nonunital in general) with these products; it is a ring when a unit exists.
as-functor: Functor from the groupoid of such tables; every finite ring arises.
why: finiteness here is only for the table format; for infinite d_i=0 it gives rings finitely generated over ℤ
origin: native
compute: check associativity on generators; unit by linear congruences
engines: GAP: RingByStructureConstants, EmptySCTable (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: finite_ring (https://github.com/thofma/Hecke.jl/blob/master/src/AssociativeAlgebraOrders/Quotients.jl)
formal: new (biadditive extension of a table)
needs: nonunital-rings.has-unit 020.hom
test: ⟨e⟩=ℤ/4 with e²=2e is a ring without unit, ≅2ℤ/8ℤ; not: e²=e/2 defines a product.
from: api:020-A08 leaf:020-r08 ; GAP ringsc.gd

### 020.finite-ring-classification
kind: decision
statement: For finite rings R,S: whether they are isomorphic, the finite set of isomorphisms, and Aut(R); for n∈ℕ a complete list of rings of order n up to isomorphism. Orders factor: R≅ΠR_p over the primes p dividing |R|.
as-functor: Hom and Iso of the full subcategory of finite rings; the p-decomposition is functorial.
why: finite: isomorphism of finitely presented rings is undecidable
origin: native
compute: finite search over images of generators; tables of rings up to order 15 in the literature and in GAP
engines: GAP: SmallRing, NumberSmallRings (https://docs.gap-system.org/doc/ref/chap0.html)
formal: new (Fintype instances on RingHom)
needs: 020.finite-ring-from-table 020.product-decomposition 020.limit
test: There are 4 rings with unit of order 4 up to isomorphism; not: ℤ/4≅F2[x]/(x²) (characteristics 4 and 2).
from: GAP small rings library

### 020.filtered-colimit
kind: universal
statement: The colimit over a filtered category is the colimit of underlying sets with operations computed at a common stage; every ring is the filtered colimit of its finitely generated subrings, and of finitely presented rings.
as-functor: Created by 020.forget-to-sets for filtered index categories.
why: filtered: coproducts are not created on sets
origin: derived 020.forget-to-sets 001.colimit
compute: elements by stage; equality semidecidable, decidable when transition maps are injective and stages computable
engines: none
formal: mathlib RingCat.FilteredColimits.colimit ; Ring.DirectLimit
needs: 020.forget-to-sets 001.colimit
test: ℚ is the colimit of the rings ℤ[1/n] ordered by divisibility; not: the colimit of ℤ→ℤ/2→ℤ/2… is ℤ.
from: Mathlib Algebra/Category/Ring/FilteredColimits
