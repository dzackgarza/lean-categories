# 019-semirings: Semirings
objects: (S,+,0,·,1) with (S,+,0) a commutative monoid, (S,·,1) a monoid, · distributive over + on both sides, and 0·x = x·0 = 0. Absorption of 0 is an axiom here: without additive cancellation it does not follow.
morphisms: maps preserving +, 0, · and 1
kind: both-none
paired-with: none
equality: elements: as in the underlying set. Morphisms: equal maps, decidable on a finite generating set. Quotients: by congruences, not by ideals. Isomorphism: decidable for finite semirings by search.
forgets-to: 019.additive-monoid 019.multiplicative-monoid 019.to-two-operations
parallel-routes: to magmas: two functors 019.additive-monoid 019.multiplicative-monoid. To sets: cell 019.carrier-agreement (components identity maps).

### 019.hom
kind: constructor
statement: A map f:S→T with f(x+y)=f x+f y, f(xy)=f x f y, f 0=0, f 1=1 is a morphism; composition is composition of maps, two morphisms are equal iff the maps are.
as-functor: Hom-functor C^op×C→Set, the subfunctor of 001.hom-set cut out by the four laws.
why: f 1=1 is a condition: n↦(n,0) from ℕ to ℕ×ℕ satisfies the other three
origin: native
compute: checking is finite when S is finite or finitely presented and T has decidable equality
engines: Macaulay2: map, isWellDefined (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; AbstractAlgebra: hom (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/fundamental_interface.jl)
formal: mathlib RingHom (stated for non-associative semirings)
needs: 001.map
test: Reduction ℕ→ℤ/3 is a morphism with 5↦2; not: ℕ→ℤ, n↦−n is one (−(2·3)≠(−2)(−3)).
from: api:019-A03 leaf:019-r03 cat:semirings:Semirings

### 019.additive-monoid
kind: functor
statement: (S,+,0,·,1) ↦ (S,+,0), f ↦ f.
as-functor: Faithful functor to 018 additive commutative monoids, conservative, preserving limits, filtered colimits and quotients by congruences.
why: none
origin: native
compute: computable whenever S is given
engines: none
formal: mathlib RingHom.toAddMonoidHom
needs: 019.hom
test: For ℕ the image of (2,3) under the operation is 5; not: it is 6.
from: api:019-A02 leaf:019-r02

### 019.multiplicative-monoid
kind: functor
statement: (S,+,0,·,1) ↦ (S,·,1), f ↦ f.
as-functor: Faithful functor to 012 monoids; it lands in monoids with absorbing element 0. Right adjoint of the monoid semiring 019.monoid-semiring.
why: none
origin: native
compute: computable whenever S is given
engines: none
formal: mathlib RingHom.toMonoidHom
needs: 019.hom
test: The operation of the image of ℕ sends (2,3) to 6 and has unit 1; not: its unit is 0.
from: api:019-A02 leaf:019-r02

### 019.to-two-operations
kind: functor
statement: S ↦ (S,+,·), forgetting 0 and 1.
as-functor: Faithful, not full functor to 069: x↦(x,0), ℕ→ℕ×ℕ, preserves both operations and not 1.
why: none
origin: native
compute: computable whenever S is given
engines: none
formal: new (projection)
needs: 019.hom 069.hom
test: The image of ℕ satisfies 069.is-distributive; not: the functor is full.
from: api:019-A02 leaf:019-r02 ; both magma routes factor through it

### 019.carrier-agreement
kind: cell
statement: The natural isomorphism with identity components between the underlying set of the additive monoid and the underlying set of the multiplicative monoid.
as-functor: Invertible 2-cell between the two composites Semirings→Monoids→Set; it restricts 069.carrier-agreement.
why: none
origin: derived 019.to-two-operations 069.carrier-agreement
compute: identity map
engines: none
formal: new (reflexivity)
needs: 019.to-two-operations 069.carrier-agreement 019.additive-monoid 019.multiplicative-monoid
test: The cardinality of ℤ/6 computed through either monoid is 6; not: (ℤ/6,+) and (ℤ/6,·) are isomorphic monoids.
from: api:019-A02 leaf:019-r02

### 019.naturals
kind: universal
statement: ℕ with its usual operations is the initial semiring: for every S there is exactly one morphism ℕ→S, n ↦ 1+…+1 (n terms), 0↦0.
as-functor: The initial object; the unique maps form a cone natural in S.
why: none
origin: native
compute: decidable arithmetic; the map is computed by repeated doubling
engines: Sage: NonNegativeIntegerSemiring (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/semirings/non_negative_integer_semiring.py)
formal: mathlib Nat.castRingHom ; Nat.uniqueRingHom
needs: 019.hom 001.map
test: The map ℕ→ℤ/5 sends 7 to 2; not: there are two morphisms ℕ→ℤ.
from: api:019-A01 leaf:019-r01 api:019-A04 leaf:019-r04 cap:semirings.natural-numbers

### 019.numeral
kind: map
statement: For k∈ℕ and S the element k_S = image of k under ℕ→S. It is preserved by every morphism.
as-functor: Natural transformation from the constant one-point functor to the underlying-set functor, one for each k; equivalently a lift S↦(S,k_S) to pointed sets.
why: none
origin: derived 019.naturals 001.map
compute: computable in every S with computable addition
engines: none
formal: mathlib Nat.cast (the case of numerals)
needs: 019.naturals
test: 12 in ℤ/5 equals 2; not: 0_S≠1_S in every semiring S (the zero semiring).
from: api:019-A01 leaf:019-r01

### 019.sum-and-product
kind: map
statement: For a finite family x:I→S the sum Σx (independent of an order of I) and, for a finite linearly ordered I, the ordered product Πx; the empty sum is 0 and the empty product 1. A power x^k is the product of k copies of x.
as-functor: Σ is the counit 021.free-commutative-monoid ⇒ id at the additive monoid; Π is the counit of 012.free-monoid at the multiplicative one. Both are natural in S.
why: finiteness of I (truth): an infinite sum of ones in ℕ has no value; order of I for Π because S need not commute
origin: derived 019.additive-monoid 021.free-commutative-monoid 012.free-monoid
compute: computable in S with computable operations
engines: GAP: Sum, Product (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Finset.sum ; List.prod (ordered product)
needs: 019.additive-monoid 019.multiplicative-monoid 012.free-monoid 021.free-commutative-monoid
test: In 2×2 matrices over ℕ, the ordered products AB and BA of elementary E12, E21 are E11 and E22; not: the product of a finite family is independent of the order in every S.
from: api:019-A01 leaf:019-r01 api:019-A04 leaf:019-r04

### 019.sum-distributes
kind: theorem
statement: For finite families (Σ_i x_i)(Σ_j y_j)=Σ_{(i,j)} x_i y_j, and Π_{i=1}^n Σ_{j∈J_i} x_{ij} = Σ_{j∈ΠJ_i} Π_i x_{i,j(i)} with factors in the order of i.
as-functor: Equality of two natural maps out of finitely supported families; the distributive law between the free monoid and the free commutative monoid monads.
why: finite index sets (truth): over formal infinite sums the left side need not exist
origin: native
compute: identity, nothing to compute
engines: none
formal: mathlib Finset.sum_mul_sum ; Finset.prod_univ_sum (commutative S) ; new for ordered products over noncommutative S
needs: 019.sum-and-product 001.product
test: (1+2)(3+4)=3+4+6+8=21; not: (1+2)(3+4)=1·3+2·4.
from: api:019-A04 leaf:019-r04

### 019.opposite
kind: functor
statement: S ↦ S^op, same addition, x·_op y = y·x.
as-functor: Involution of the category, commuting with 019.additive-monoid.
why: none
origin: derived 069.opposite
compute: computable whenever S is given
engines: none
formal: mathlib MulOpposite
needs: 069.opposite
test: ℕ^op=ℕ; not: every semiring is isomorphic to its opposite.
from: needed for right modules

### 019.limit
kind: universal
statement: Limits of small diagrams are limits of underlying sets with componentwise structure and constants (0),(1); the mediator of a cone is unique. Includes products, the terminal semiring with one element, equalizers and pullbacks.
as-functor: Limit functor, created by the underlying-set functor through 019.to-two-operations.
why: none
origin: derived 019.to-two-operations 069.limit
compute: componentwise for finite diagrams
engines: none
formal: mathlib Pi.semiring ; Prod.instSemiring (binary products)
needs: 069.limit 019.to-two-operations
test: In ℕ×ℤ/2, (3,1)²=(9,1); not: ℕ→ℕ×ℕ, n↦(n,0) is the structure map of a cone (it misses 1).
from: api:019-A04 leaf:019-r04

### 019.subsemiring-generated
kind: universal
statement: For A⊆S the smallest subset containing A,0,1 closed under + and ·; it consists of the finite sums of finite products of elements of A.
as-functor: Closure operator on subsets of S; for f:S→T, f(⟨A⟩)=⟨f A⟩.
why: none
origin: native
compute: saturation when the result is finite; membership undecidable in general (it contains the membership problem of submonoids of matrix rings)
engines: none
formal: mathlib Subsemiring.closure
needs: 019.sum-and-product 001.image
test: In ℤ the subsemiring generated by −1 is ℤ; not: the one generated by 2 contains −2.
from: api:019-A04 leaf:019-r04

### 019.congruence-quotient
kind: universal
statement: For a congruence ~ (equivalence compatible with + and ·) S/~ is a semiring with projection S→S/~ universal among morphisms identifying ~-related elements. Every surjective morphism is the quotient by its kernel pair. Coequalizers are quotients by generated congruences.
as-functor: Left adjoint to the inclusion of semirings into semirings with congruence; exact in the sense of regular epi/kernel pair.
why: none
origin: derived 019.to-two-operations 069.quotient
compute: finite S: congruence closure; in general undecidable
engines: none
formal: mathlib RingCon.Quotient ; RingCon.lift (mediator)
needs: 069.quotient 019.hom
test: ℕ modulo the congruence generated by 2~3 has 3 classes; not: a morphism with preimage {0} of 0 is injective (ℕ→{0,1}, Boolean sum, sends 1 and 2 to 1).
from: api:019-A04 leaf:019-r04

### 019.colimit
kind: universal
statement: Every small diagram of semirings has a colimit: the quotient of the free semiring on the disjoint union of the underlying sets by the congruence generated by all operations and transition maps. The mediator is unique. Filtered colimits are computed on underlying sets.
as-functor: Colimit functor, left adjoint of the constant diagram.
why: none
origin: native
compute: a presentation is always computable from presentations; equality in it is undecidable in general; computable for finite results
engines: none
formal: new (from the general theorem for models of algebraic theories; MonCat.Colimits.colimitIsColimit is the analogue for monoids)
needs: 019.congruence-quotient 019.monoid-semiring
test: The coproduct of ℕ with S is S; not: the underlying set of a coproduct is the disjoint union of the sets.
from: Mathlib CategoryTheory

### 019.monoid-semiring
kind: functor
statement: For a monoid M and a semiring S, S[M]: finitely supported functions M→S with convolution. For S=ℕ, morphisms ℕ[M]→T correspond to monoid morphisms M→(T,·).
as-functor: ℕ[−] is left adjoint to 019.multiplicative-monoid; S[M] is functorial in both. With M free on X it gives the free semiring on the set X.
why: finite support (truth): convolution of arbitrary functions is an infinite sum
origin: native
compute: computable with decidable equality in M and computable S
engines: GAP: FreeMagmaRing, GroupRing (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib MonoidAlgebra ; MonoidAlgebra.lift (adjunction over commutative coefficients) ; MonoidAlgebra.liftNCRingHom (arbitrary coefficients)
needs: 019.multiplicative-monoid 001.finitely-supported-functions 012.free-monoid
test: In ℕ[ℕ] with generator x, (1+x)²=1+2x+x²; not: ℕ[M] is commutative for M free on two generators.
from: Mathlib Algebra/MonoidAlgebra

### 019.matrix-semiring
kind: functor
statement: For n∈ℕ the set of n×n arrays over S with entrywise sum and (AB)_{ij}=Σ_k A_{ik}B_{kj}; f:S→T acts entrywise. For n=0 it is the zero semiring.
as-functor: Functor Semirings→Semirings; compatible with 019.additive-monoid as the n²-fold power.
why: finite n (truth): the sum over k is finite; for infinite index sets use column-finite arrays
origin: native
compute: computable from computable operations
engines: Oscar: tropical_semiring (https://github.com/oscar-system/Oscar.jl/blob/master/src/TropicalGeometry/semiring.jl) ; Macaulay2: matrix (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Matrix.semiring
needs: 019.sum-and-product
test: Over ℕ, [[1,1],[0,1]]³=[[1,3],[0,1]]; not: 2×2 matrices over ℕ commute.
from: Mathlib Data/Matrix/Mul

### 019.ring-completion
kind: functor
statement: For S the ring S^gp: the additive group completion of (S,+) with the induced multiplication, and the morphism S→S^gp universal among morphisms to rings.
as-functor: Left adjoint of the inclusion 020.to-semirings. The unit is injective iff + is cancellative.
why: none
origin: native
compute: pairs (x,y) with (x,y)~(x',y') iff ∃k x+y'+k=x'+y+k; decidable when that existence is, e.g. cancellative S with decidable equality
engines: none
formal: mathlib Algebra.GrothendieckAddGroup, Algebra.GrothendieckAddGroup.lift (the additive group) ; new for the induced multiplication and the universal property among rings
needs: 019.additive-monoid 017.forget-to-additive-monoids 020.to-semirings
test: ℕ completes to ℤ; not: the unit is injective for the tropical semiring (its completion is 0, since x+x=x).
from: Mathlib GroupTheory/MonoidLocalization/GrothendieckGroup

### 019.is-semiring
kind: decision
statement: Whether data (S,+,0,·,1) on a set satisfy the semiring laws, including absorption.
as-functor: Predicate on objects of 069 with two chosen points, invariant under isomorphism; the category is the full subcategory where it holds, with unit-preserving maps.
why: finiteness for deciding (computability)
origin: derived 069.is-distributive 069.law-subcategories
compute: finite S: check all triples
engines: GAP: IsAssociative, IsDistributive (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Semiring (a structure; the test is new)
needs: 069.law-subcategories 069.is-distributive
test: ({0,1},max,0,min,1) is a semiring; not: ({0,1},max,0,max,0) is one (0 is not absorbing: max(0,1)=1).
from: api:019-A04 leaf:019-r04 cat:distributive_magmas_and_additive_magmas:DistributiveMagmasAndAdditiveMagmas.AdditiveAssociative.AdditiveCommutative.AdditiveUnital.Associative ; Sage omits absorption from its axioms

### 019.natural-order
kind: functor
statement: x ≤ y iff ∃z x+z=y: a preorder compatible with + and ·. It is a partial order iff x+a+b=x implies x+a=x. For idempotent S (x+x=x) it is a semilattice order with x+y=sup(x,y).
as-functor: Functor from semirings to preordered sets (every morphism is monotone); on idempotent semirings to join-semilattices with 0.
why: none
origin: native
compute: decidable for finite S, and for idempotent S with decidable equality by testing x+y=y
engines: none
formal: mathlib CanonicallyOrderedAdd (a given order is this relation), IdemSemiring.ofSemiring, IdemSemiring.add_eq_sup (the semilattice order for x+x=x) ; new for the preorder on a general semiring and the criterion for a partial order
needs: 019.additive-monoid 008.poset
test: On ℕ it is the usual order; not: on ℤ it is a partial order (x ≤ y for all x,y).
from: Mathlib Algebra/Order

### 019.tropical
kind: constructor
statement: For a linearly ordered commutative additive monoid Γ whose addition is monotone, T_min(Γ)=Γ∪{∞} with sum min, product +, zero ∞, one 0; T_max(Γ)=Γ∪{−∞} with sum max. Both are commutative idempotent semirings, exchanged by reversing the order.
as-functor: Functor from linearly ordered commutative monoids with monotone additive maps to idempotent commutative semirings.
why: linear order: min must be defined (truth); a lattice order would suffice with inf, provided + distributes over inf
origin: native
compute: computable with decidable order and computable addition
engines: Sage: TropicalSemiring (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/semirings/tropical_semiring.pyx) ; Oscar: tropical_semiring (https://github.com/oscar-system/Oscar.jl/blob/master/src/TropicalGeometry/semiring.jl)
formal: mathlib MinTropical (with the convention min)
needs: 019.hom 009.linear-order
test: In T_min(ℤ), 3⊕5=3 and 3⊙5=8, and ∞⊙5=∞; not: 3⊕5=8.
from: cap:semirings.tropical-construction cap:semirings.tropical-base-change

### 019.tropical-units
kind: theorem
statement: For Γ a linearly ordered commutative group the units of T_min(Γ) are exactly Γ, all elements but ∞, so the units group is Γ. The element of order 1 is 0∈Γ and every other unit has infinite multiplicative order; ∞ is not a unit.
as-functor: The composite units∘T_min is naturally isomorphic to forgetting the order.
why: linear order implies Γ is torsion-free (truth): n·g=0 with g>0 is impossible
origin: native
compute: decidable equality with 0
engines: Sage: multiplicative_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/semirings/tropical_semiring.pyx)
formal: new (from MinTropical and the order axioms)
needs: 019.tropical 012.units
test: In T_min(ℤ) the element 1∈ℤ has infinite multiplicative order; not: it is the multiplicative identity (that is 0∈ℤ).
from: cap:semirings.tropical-multiplicative-order

### 019.kleene-star
kind: map
statement: For an n×n matrix A over an idempotent semiring in which the sum exists, A⁺=⊕_{k≥1}A^k and A*=I⊕A⁺. Over T_min(Γ), Γ a linearly ordered group, A* exists iff no directed cycle has negative weight, and then A*=⊕_{k<n}A^k; entry (i,j) is the least weight of a path from i to j. A* is the least solution of X=I⊕AX.
as-functor: Natural in Γ for order-preserving group maps on matrices without negative cycles.
why: the cycle condition: for the 1×1 matrix (−1) over ℤ the powers −k have no minimum. n finite so that paths reduce to at most n−1 steps
origin: native
compute: Floyd–Warshall in O(n³) operations, detecting negative cycles
engines: Sage: strong_transitive_closure, weak_transitive_closure (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/semirings/tropical_matrix.py)
formal: mathlib KleeneAlgebra (star axioms; the matrix theorem is new)
needs: 019.matrix-semiring 019.tropical 019.natural-order
test: For A=[[∞,1],[1,∞]], A*=[[0,1],[1,0]] in T_min(ℤ); not: the star of (−1) exists in T_min(ℤ).
from: cap:semirings.tropical-matrix-closure

### 019.cycle-mean
kind: map
statement: For an n×n matrix A over T_min(Γ), Γ an ordered subgroup of ℚ (or of a divisible ordered group), the minimum over directed cycles c of weight(c)/length(c), or ∞ if there is none. If A is irreducible and has a cycle it is the unique eigenvalue λ: Ax=λ⊙x with x≠∞.
as-functor: Invariant under simultaneous permutation of rows and columns; natural for ordered group maps.
why: divisibility: a mean such as 1/2 need not lie in Γ. Irreducibility for uniqueness: a diagonal matrix with entries 1,2 has two eigenvalues
origin: native
compute: Karp's algorithm: min_v max_k (D_n(v)−D_k(v))/(n−k), O(n³)
engines: Sage: extremum_cycle_mean (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/semirings/tropical_matrix.py)
formal: new (cycles of a weighted digraph and ordered division)
needs: 019.matrix-semiring 019.tropical
test: For A=[[∞,1],[2,∞]] the minimal cycle mean is 3/2; not: it is 1.
from: cap:semirings.tropical-cycle-mean

### 019.subset-semiring
kind: functor
statement: For a monoid M the power set of M with union and product AB={ab}; zero ∅, one {1}. It is the free complete idempotent semiring on M (complete: arbitrary sums exist and products distribute over them): morphisms preserving arbitrary sums into a complete idempotent S correspond to monoid morphisms M→S. For M free on an alphabet these are languages.
as-functor: Functor from monoids to complete idempotent semirings, left adjoint to the multiplicative monoid there.
why: arbitrary sums must exist in the target: {0}∪… over ℕ with max has no sum of all elements
origin: native
compute: finite subsets of computable M are computable; regular subsets of a free monoid have decidable equality
engines: none
formal: mathlib SetSemiring.imageHom, SetSemiring.instIdemSemiringOfMonoid, Language (free monoids), IsQuantale (products distribute over arbitrary suprema) ; new for the adjunction
needs: 019.multiplicative-monoid 001.powerset 019.natural-order
test: {a}·{b,c}={ab,ac}; not: the product of subsets distributes over intersection (for {a,1}, B={1}, C={a} the products meet in {a} while B∩C=∅).
from: Mathlib Algebra/Order/Kleene, Computability/Language

### 019.units-and-invertible-sums
kind: theorem
statement: The units of S form the group 012.units of the multiplicative monoid; additively invertible elements form a two-sided ideal V(S). S is a ring iff V(S)=S iff 1 has an additive inverse.
as-functor: S↦V(S) is a subfunctor of the additive monoid.
why: none
origin: native
compute: decidable when additive inverses can be searched (finite S)
engines: none
formal: mathlib Units, IsAddUnit.addSubmonoid, IsAddUnit.mul_left, IsAddUnit.mul_right (V(S) is a submonoid closed under multiplication by S) ; new for V(S) as a two-sided ideal and the criterion for a ring
needs: 019.multiplicative-monoid 019.additive-monoid 012.units
test: V(ℕ)={0}; not: ℕ×ℤ is a ring.
from: recognises rings among semirings
