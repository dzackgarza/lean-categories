# 012-monoids: Monoids
objects: a semigroup M with an element 1 satisfying 1x=x=x1
morphisms: maps preserving products and 1
kind: both-none
paired-with: none; chosen generators and relations form presented-monoids, with functor presented-monoids.realize
equality: elements: equality of the set; morphisms: decidable on monoid generators of the source when the target has decidable equality; isomorphism: 010.is-isomorphic, undecidable for finite presentations
forgets-to: 012.forget-to-semigroups 012.forget-to-unital-magmas 012.delooping
parallel-routes: to magmas through semigroups and through unital magmas: cell 012.magma-cell (identity components)

### 012.monoid
kind: constructor
statement: A set X, an associative m and a unit u: 1→X. The unit is unique, so (X,m) determines it.
as-functor: object part; monoid objects of (Set,×).
why: none
origin: native
compute: finite tables: associativity and unit are checked
engines: GAP: MonoidByMultiplicationTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/grptbl.gd)
formal: mathlib MonCat.of
needs: 011.semigroup unital-magmas.unital-magma
test: (ℕ,max,0) is a monoid. not: (ℕ_{>0},+) with any unit is.
from: m:groups:Monoid_class api:012-A01 leaf:012-r01 cat:monoids:Monoids cat:additive_monoids:AdditiveMonoids

### 012.forget-to-semigroups
kind: functor
statement: (M,1)↦M; faithful, not full, with left adjoint 012.adjoin-unit.
as-functor: creates limits and filtered colimits.
why: none
origin: native
compute: all
engines: none
formal: mathlib MonCat.hasForgetToSemigroup
needs: 012.monoid 011.semigroup
test: a surjective semigroup homomorphism of monoids preserves 1. not: every semigroup homomorphism of monoids preserves 1.
from: api:012-A02 leaf:012-r02

### 012.forget-to-unital-magmas
kind: functor
statement: (M,1)↦(M,1); full and faithful, the associative objects.
as-functor: replete reflective inclusion.
why: none
origin: native
compute: all
engines: none
formal: mathlib Monoid.toMulOneClass (the structure) ; new for the functor: Mathlib has no category of unital magmas
needs: 012.monoid unital-magmas.unital-magma
test: it preserves 1. not: it is essentially surjective (octonion units).
from: ; Mathlib/Algebra/Group/Monoid.lean

### 012.magma-cell
kind: cell
statement: The two composites Mon→Mag agree; components are identity homomorphisms.
as-functor: invertible 2-cell between composites of 012.forget-to-semigroups with 011.forget-to-magmas and 012.forget-to-unital-magmas with unital-magmas.forget-to-magmas.
why: none
origin: derived 012.forget-to-semigroups 011.forget-to-magmas
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: 012.forget-to-semigroups 012.forget-to-unital-magmas 011.forget-to-magmas unital-magmas.forget-to-magmas
test: both routes send (ℤ,·,1) to (ℤ,·). not: a ring gives one magma by both of its monoids.
from: ; route comparison

### 012.delooping
kind: functor
statement: BM is the category with one object ∗ and End(∗)=M; functors BM→BN are homomorphisms, natural transformations f⇒g are n with n f(x)=g(x) n.
as-functor: fully faithful from Mon to categories with functors as morphisms; the 2-cells give Hom(M,N) the structure of a category.
why: none
origin: native
compute: all
engines: none
formal: mathlib CategoryTheory.SingleObj.mapHom
needs: 012.monoid
test: natural automorphisms of id_{BG} are the centre of G. not: equivalent categories BM≃BN imply equality of M and N.
from: ; Mathlib/CategoryTheory/SingleObj.lean

### 012.nerve
kind: functor
statement: N(BM) with k-simplices M^k and faces multiplying neighbours; |N(BM)| is the classifying space. For a group it has π₁=G and no higher homotopy.
as-functor: Mon→sSet, the composite of 012.delooping with the nerve.
why: finite M only for listing nondegenerate simplices of a given degree (computability).
origin: derived 012.delooping 010.op
compute: each finite skeleton for finite M
engines: Sage: nerve (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/finite_monoids.py) ; GAP hap: ResolutionFiniteGroup (https://github.com/gap-packages/hap/blob/cdbd12785b7d/lib/hap.gd)
formal: mathlib CategoryTheory.nerve
needs: 012.delooping
test: N(Bℤ/2) has one nondegenerate simplex in each degree. not: |N(BM)| is a K(π,1) for every monoid M.
from: op:finite_monoids:FiniteMonoids.ParentMethods.nerve

### 012.one
kind: method
statement: 1_M∈U(M).
as-functor: unital-magmas.one restricted along 012.forget-to-unital-magmas; the lift Mon→Set_*.
why: none
origin: derived 012.forget-to-unital-magmas unital-magmas.one
compute: all
engines: none
formal: mathlib MonoidHom.map_one
needs: unital-magmas.one
test: the unit of M^X is the constant map 1. not: 1 is the only idempotent of a monoid.
from: cat:finite_monoids:FiniteMonoids cat:monoids:Monoids.Subquotients api:012-A02 leaf:012-r02 op:monoids:Monoids.Subquotients.ParentMethods.one op:monoids:Monoids.WithRealizations.ParentMethods.one op:magmas:Magmas.Unital.Realizations.ParentMethods.one

### 012.power
kind: method
statement: x^n for n∈ℕ with x^0=1; the unique homomorphism (ℕ,+)→M with 1↦x, since (ℕ,+)=F_Mon(1).
as-functor: natural transformation U×ℕ⇒U; Hom_Mon((ℕ,+),M)≅U(M).
why: none
origin: derived 012.forget-to-semigroups 012.free-adjunction
compute: O(log n) products
engines: GAP: POW (https://github.com/gap-system/gap/blob/v4.14.0/lib/relation.gd) ; Sage: powers (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/monoids.py)
formal: mathlib powersHom
needs: 012.free-adjunction
test: 3^4=81=1 in ℤ/10 under ·. not: (xy)^n=x^n y^n in every monoid.
from: api:001-A50 leaf:001-r50 api:012-A03 leaf:012-r03 cap:monoids.power op:monoids:Monoids.ElementMethods.powers m:groups:multiple m:groups:multiples ; Sage generic multiple is the additive case

### 012.fold
kind: method
statement: For a list (x_1,…,x_k), k≥0, the product x_1⋯x_k, equal to 1 for k=0; prod(l·l')=prod(l)prod(l').
as-functor: the counit F_Mon U⇒id, natural in M.
why: finite lists: an infinite product has no meaning without a topology (truth).
origin: derived 012.forget-to-sets 012.free-adjunction
compute: k-1 products
engines: Sage: prod (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/monoids.py) ; GAP: Product (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd)
formal: mathlib FreeMonoid.lift
needs: 012.free-adjunction
test: prod(∅)=1. not: prod is invariant under permutation of the list in S₃.
from: api:012-A05 leaf:012-r05 op:monoids:Monoids.ParentMethods.prod

### 012.forget-to-sets
kind: functor
statement: U: Mon→Set, monadic (the list monad), conservative, creating limits and filtered colimits.
as-functor: composite 010.forget-to-sets∘011.forget-to-magmas∘012.forget-to-semigroups.
why: none
origin: derived 012.forget-to-semigroups 010.forget-to-sets
compute: all
engines: none
formal: mathlib MonCat.forget_createsLimits
needs: 010.forget-to-sets
test: U(M×N)=U(M)×U(N). not: U preserves coproducts.
from: api:012-A02 leaf:012-r02

### 012.free-monoid
kind: functor
statement: F_Mon(S)=S*, all finite words with concatenation and the empty word; F_Mon(k) relabels. Length is the homomorphism to (ℕ,+) sending letters to 1. F_Mon(S)≅F_Sg(S)^1.
as-functor: Set→Mon.
why: none
origin: native
compute: every S with decidable equality; carrier ⊔_n S^n, so an enumeration is transported from S
engines: GAP: FreeMonoid (https://github.com/gap-system/gap/blob/v4.14.0/lib/monoid.gd) ; Sage: FreeMonoid (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/free_monoid.py)
formal: mathlib FreeMonoid
needs: 012.monoid 011.free-semigroup
test: S={0,1}: 4 words of length 2. not: F_Mon(∅) is empty.
from: api:012-A08 leaf:012-r08 cap:monoids.free-and-indexed cap:monoids.string-words m:groups:FreeMonoid m:groups:FreeMonoidElement m:groups:IndexedFreeMonoid m:groups:IndexedFreeMonoidElement m:groups:IndexedMonoid m:groups:IndexedMonoidElement m:groups:to_list m:groups:to_word m:groups:to_word_list

### 012.free-adjunction
kind: universal
statement: Hom_Mon(F_Mon(S),M)≅Hom_Set(S,U(M)); unit s↦(s); transpose a: w↦∏a(w_i). The inclusion F_Sg(S)→F_Mon(S) is the comparison with 011.
as-functor: adjunction F_Mon⊣U.
why: none
origin: native
compute: every computable M
engines: none
formal: mathlib FreeMonoid.lift
needs: 012.free-monoid
test: the extension of a↦2,b↦3 to (ℤ,·) sends aba to 12. not: a homomorphism from F_Mon(S) is determined by its values on words of length 2.
from: api:012-A08 leaf:012-r08

### 012.word-letters
kind: method
statement: For w∈S*: length, the letter at position i, the occurrence count |w|_s, the support (set of letters occurring), the leading and trailing letter of w≠1, syllables (maximal blocks s^n).
as-functor: length and |·|_s are homomorphisms to (ℕ,+), natural in S for injections; support is a homomorphism to (P_fin(S),∪).
why: w≠1 for leading and trailing letters: the empty word has none (truth).
origin: native
compute: linear in the length
engines: Sage: support, leading_support, trailing_support (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/indexed_free_monoid.py) ; Sage: syllables (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/free_group.py)
formal: mathlib FreeMonoid.toList
needs: 012.free-monoid
test: support(aba)={a,b} and |aba|_a=2. not: support(uv)=support(u)∩support(v).
from: m:groups:support m:groups:leading_support m:groups:trailing_support

### 012.reversal
kind: comparison
statement: rev: S*→(S*)^op, w↦reversed word, an isomorphism with rev²=id; so F_Mon(S)≅F_Mon(S)^op naturally in S.
as-functor: natural isomorphism F_Mon⇒op∘F_Mon.
why: none
origin: native
compute: linear
engines: none
formal: mathlib FreeMonoid.instStarMul
needs: 012.free-monoid 010.opposite
test: rev(ab)=ba. not: rev is an endomorphism of S* for |S|≥2.
from: ; Mathlib/Algebra/FreeMonoid/Basic.lean

### 012.adjoin-unit
kind: functor
statement: S↦S^1=S⊔{1}, left adjoint of 012.forget-to-semigroups.
as-functor: Semigrp→Mon.
why: none
origin: derived 012.forget-to-semigroups unital-magmas.adjoin-unit
compute: all
engines: none
formal: mathlib MonCat.adjoinOneAdj
needs: unital-magmas.adjoin-unit
test: (ℤ_{>0},+)^1≅(ℕ,+). not: ℤ/2 with a new unit adjoined is a group.
from: ; Mathlib/Algebra/Category/MonCat/Adjunctions.lean

### 012.is-unit
kind: decision
statement: x is a unit iff ∃y xy=1=yx; the inverse y is unique.
as-functor: the extent is the image of 012.units; preserved by homomorphisms, reflected only by local ones.
why: finite M, or a structure theorem, for the decision (computability): undecidable for finitely presented monoids.
origin: native
compute: finite M: search in the powers of x; ℤ/n: gcd; matrices over a commutative ring: determinant is a unit
engines: GAP: IsUnit (https://github.com/gap-system/gap/blob/v4.14.0/lib/ring.gd) ; GAP: InverseMutable (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; Sage: is_unit (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/discrete_valuation.py)
formal: mathlib IsUnit
needs: 012.monoid
test: 5 is a unit in (ℤ/12,·). not: 4 is.
from: api:012-A06 leaf:012-r06

### 012.inverse
kind: method
statement: On the units of M, x↦x^{-1}; more generally the partial map with domain U(M^×).
as-functor: map U(M^×)→U(M^×), natural in M.
why: domain restricted to units: 2 has no inverse in (ℤ,·) (truth).
origin: derived 012.units 013.inverse
compute: as 012.is-unit; x^{o(x)-1} for x of finite order
engines: GAP: Inverse (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; Sage: inverse (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_element.pyx)
formal: mathlib Units.inv_mul
needs: 012.units 013.inverse
test: 3^{-1}=7 in ℤ/10. not: every nonzero element of ℤ/10 has an inverse.
from: api:012-A06 leaf:012-r06 op:monoids:Monoids.ElementMethods.inverse cap:monoids.power

### 012.units
kind: functor
statement: M^×: elements with two-sided inverses, a group; f restricts to M^×→N^×; inclusion U(M^×)→U(M).
as-functor: Mon→Grp, right adjoint to 013.forget-to-monoids: Hom_Mon(G,M)≅Hom_Grp(G,M^×).
why: none
origin: native
compute: M^× by 012.is-unit for finite M
engines: GAP: Units (https://github.com/gap-system/gap/blob/v4.14.0/lib/ring.gd)
formal: mathlib GrpCat.forget₂MonAdj
needs: 012.is-unit 013.group
test: (ℤ/8,·)^×≅ℤ/2×ℤ/2. not: M^× is trivial whenever M^gp is trivial (M=ℤ/3⊔{0}, a group with a zero adjoined, has M^gp=1 and units ℤ/3).
from: api:001-A32 leaf:001-r32 api:012-A04 leaf:012-r04 api:012-A06 leaf:012-r06

### 012.submonoid
kind: constructor
statement: A subset containing 1 and closed under products; generated submonoid = products of all finite words in the generators.
as-functor: Sub: Mon^op→Poset by preimage; image under f is a submonoid. As closure: left adjoint of Sub(M)→P(U(M)).
why: finite result for listing; membership undecidable for finitely generated submonoids of 3×3 integer matrices (computability).
origin: native
compute: finite M: closure; free M: regular expressions and automata (rational subsets are decidable)
engines: GAP: Submonoid (https://github.com/gap-system/gap/blob/v4.14.0/lib/monoid.gd) ; Sage: submonoid (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/monoids.py)
formal: mathlib Submonoid.closure
needs: 011.subsemigroup 012.one
test: the submonoid of (ℕ,+) generated by 3,5 omits exactly 1,2,4,7. not: every submonoid of a group is a subgroup.
from: op:monoids:Monoids.ParentMethods.submonoid cap:monoids.automatic-semigroup-closure

### 012.generators
kind: comparison
statement: Generating sets at three levels: if X generates M as a monoid then X∪{1} generates it as a semigroup; if X generates a group G as a group then X∪X^{-1} generates it as a monoid, and X alone does when all x∈X have finite order. For products, the coordinate copies of generating sets generate finite products as monoids, in general not as semigroups.
as-functor: natural transformations between the functors of generating families of a monoid under the forgetful functors.
why: finite order in the last clause: {1} generates (ℤ,+) as a group and not as a monoid (truth).
origin: native
compute: all
engines: Sage: monoid_generators, semigroup_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/automatic_semigroup.py) ; Sage: group_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/cactus_group.py)
formal: mathlib Group.fg_iff_monoid_fg, Subgroup.closure_toSubmonoid, Subgroup.closure_toSubmonoid_of_isOfFinOrder ; new for generating sets of finite products
needs: 012.submonoid generated-semigroups.generated-semigroup
test: {1} generates ℤ/5 as a semigroup. not: {(1,0),(0,1)} generates (ℕ²,+) as a semigroup.
from: op:monoids:Monoids.ParentMethods.semigroup_generators op:finite_groups:FiniteGroups.ParentMethods.monoid_generators op:finite_groups:FiniteGroups.ParentMethods.semigroup_generators op:groups:Groups.ParentMethods.monoid_generators op:monoids:Monoids.CartesianProducts.ParentMethods.monoid_generators m:groups:monoid_generators

### 012.order
kind: method
statement: o(x)= least n>0 with x^n=1, or ∞; then x is a unit if o(x)<∞ and ⟨x⟩≅ℤ/o(x). For a tuple o((x_i))=lcm(o(x_i)), and ∞ if some o(x_i)=∞ or the orders are unbounded.
as-functor: map U(M)→ℕ∪{∞}; o(f(x)) divides o(x); invariant under Aut(M).
why: decidable equality with 1 and a bound for termination: finiteness of o(x) is undecidable in finitely presented groups (computability).
origin: native
compute: finite M; from a multiple N of o(x) by factoring N; from bounds by baby-step giant-step
engines: GAP: Order (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; Sage: multiplicative_order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/matrix_gps/group_element_gap.pyx) ; Sage: additive_order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/qmodnz_element.py) ; Sage: order_from_multiple, order_from_bounds, has_order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/generic.py) ; SymPy: order (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: mathlib orderOf (value 0 for infinite order), Prod.orderOf
needs: 012.power
test: 2 has order 4 in (ℤ/5)^×. not: o(xy)=lcm(o(x),o(y)) in S₃.
from: op:monoids:Monoids.CartesianProducts.ElementMethods.multiplicative_order op:commutative_additive_groups:CommutativeAdditiveGroups.CartesianProducts.ElementMethods.additive_order m:groups:multiplicative_order m:groups:order_from_bounds m:groups:order_from_multiple m:groups:has_order

### 012.discrete-log
kind: method
statement: For x,y∈M the set {n∈ℕ : x^n=y}; it is empty, a single point or a coset i+pℕ. For units of finite order the canonical value is the class in ℤ/o(x). Simultaneously: {(a,b): x^a=y^b}, a submonoid of ℕ².
as-functor: fibre of 012.power over y; natural under homomorphisms f by inclusion of fibres.
why: finite ⟨x⟩ and decidable equality for termination (computability).
origin: native
compute: baby-step giant-step, Pollard rho and kangaroo, Pohlig–Hellman when o(x) factors
engines: GAP: LogFFE (https://github.com/gap-system/gap/blob/v4.14.0/lib/ffe.gd) ; Sage: discrete_log (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/additive_abelian_wrapper.py) ; Sage: bsgs, discrete_log_rho, discrete_log_lambda, linear_relation (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/generic.py)
formal: mathlib Submonoid.log (one exponent) ; new for the solution set and the simultaneous form
needs: 012.order
test: log_3(13) in (ℤ/17)^× is 4. not: log_4(3) exists in (ℤ/17)^×.
from: m:groups:discrete_log m:groups:discrete_log_generic m:groups:discrete_log_lambda m:groups:discrete_log_rho m:groups:bsgs m:groups:linear_relation m:groups:merge_points m:groups:discrete_exp

### 012.limit
kind: theorem
statement: 012.forget-to-semigroups creates limits: product with unit (1_i), equalizer, pullback, inverse limits. The trivial monoid is both terminal and initial, so there are zero homomorphisms.
as-functor: the limit functor is right adjoint to constant diagrams.
why: none
origin: derived 012.forget-to-semigroups 011.limit
compute: as 010.limit
engines: none
formal: mathlib MonCat.forget_createsLimits
needs: 011.limit 012.one
test: Hom_Mon(1,M) has one element. not: Hom_Mon(M,N) is empty for some M and N (the constant map 1 is always there).
from: api:012-A07 leaf:012-r07 cat:monoids:Monoids.CartesianProducts

### 012.coproduct
kind: universal
statement: Free product ∗M_i: reduced words (x_1,…,x_n) with x_k≠1 from alternating factors; the empty word is 1; injections are injective; for f_i: M_i→N a unique homomorphism. Decidable equality of the M_i decides equality.
as-functor: left adjoint to the diagonal; compatible with F_Mon: F(S⊔T)=F(S)∗F(T).
why: decidable test x=1 in each factor to reduce words (computability).
origin: native
compute: all computable families; listing is infinite as soon as two factors are nontrivial
engines: GAP: FreeProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd)
formal: mathlib Monoid.CoprodI.lift
needs: 011.coproduct
test: (ℕ,+)∗(ℕ,+)≅F_Mon({a,b}). not: ({0,1},·)∗({0,1},·) is finite.
from: ; Mathlib/GroupTheory/CoprodI.lean

### 012.colimit
kind: theorem
statement: All small colimits exist; pushouts M∗_A N are quotients of M∗N. If A is a group and A→M, A→N are injective, then M and N embed in M∗_A N (Howie); in general they do not. Filtered colimits are created by U.
as-functor: left adjoint of the constant-diagram functor.
why: decidability of equality fails already for finite presentations (computability).
origin: native
compute: filtered: operation always; finite: a presentation in presented-monoids
engines: none
formal: mathlib MonCat.Colimits.colimitCocone, Monoid.PushoutI.of_injective (A a group) ; new for the comparison of the two pushouts
needs: 012.coproduct 010.quotient
test: the pushout of 1←(ℕ,+)→(ℕ,+) with 1↦2 on the right is ℤ/2. not: a pushout of monomorphisms of monoids has monic legs.
from: ; Mathlib/Algebra/Category/MonCat/Colimits.lean

### 012.congruence-quotient
kind: universal
statement: 010.congruence, 010.quotient and 010.kernel-congruence apply; M/~ has unit [1]. The class of 1 is a submonoid and does not determine ~.
as-functor: as 010.quotient.
why: none
origin: derived 012.forget-to-semigroups 010.quotient
compute: as 010.quotient
engines: none
formal: mathlib Con.lift
needs: 010.quotient
test: (ℕ,+)/(3~5) has 5 elements. not: congruences of a monoid correspond to submonoids.
from: ; Mathlib/GroupTheory/Congruence/Hom.lean

### 012.group-completion
kind: universal
statement: For a monoid M the group M^gp with M→M^gp initial among homomorphisms to groups: generators [m], relations [m][n]=[mn].
as-functor: left adjoint of 013.forget-to-monoids; sequence of adjoints gp⊣forget⊣units.
why: injectivity of M→M^gp needs more than cancellation: Malcev's cancellative semigroup does not embed in a group (truth).
origin: native
compute: a presentation, 012.colimit; for commutative M see 021.grothendieck-group; for Ore monoids fractions
engines: none
formal: new as a presented group; commutative case Algebra.GrothendieckGroup.lift
needs: 012.colimit 013.group
test: F_Mon(S)^gp≅F_Grp(S). not: ({0,1},·)^gp has two elements.
from: ; Malcev 1937

### 012.localization
kind: universal
statement: For a subset S⊆M the monoid S^{-1}M with M→S^{-1}M universal among maps sending S to units. If S is a submonoid and a left Ore set (for s∈S, m∈M there are s'∈S, m'∈M with s'm=m's; and ms=m's⇒tm=tm' for some t∈S), elements are fractions s^{-1}m.
as-functor: functor on pairs (M,S); left adjoint of N↦(N,N^×).
why: the Ore condition gives the fraction form; localizing F_Mon({a,b}) at itself gives the free group, whose element a^{-1}ba^{-1}b is not a single fraction (truth).
origin: native
compute: Ore case with a computable common multiple; otherwise a presentation
engines: none
formal: mathlib OreLocalization.universalMulHom, OreLocalization.universalMulHom_unique (a submonoid with chosen Ore data) ; new for an arbitrary subset, as a presented monoid (CategoryTheory.MorphismProperty.Localization is the construction for the one-object category)
needs: 012.group-completion 012.submonoid
test: (ℕ_{>0},·) localized at itself is (ℚ_{>0},·). not: M→S^{-1}M is always injective.
from: ; Mathlib/GroupTheory/OreLocalization/Basic.lean

### 012.endomorphism-monoid
kind: constructor
statement: For an object A of any category C, End_C(A) with composition; for a set X, all self-maps of X; for a monoid M, End_Mon(M) is a submonoid of the self-maps of U(M).
as-functor: Core(C)→Mon by conjugation.
why: finite A only for listing (computability).
origin: native
compute: finite sets: transformations; objects with generators: images of generators
engines: GAP: FullTransformationSemigroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/semitran.gd) ; GAP: Transformation (https://github.com/gap-system/gap/blob/v4.14.0/lib/trans.gd)
formal: mathlib CategoryTheory.End.monoid
needs: 012.monoid
test: |End({1,2,3})|=27. not: End is a functor on C for all morphisms.
from: ; Mathlib/CategoryTheory/Endomorphism.lean

### 012.dedekind-finite
kind: decision
statement: M is Dedekind-finite iff xy=1 implies yx=1; true for finite, commutative or cancellative M.
as-functor: full subcategory closed under submonoids and products.
why: the property is genuine: shift operators on sequences satisfy pq=1≠qp (truth); finite M for a trivial decision (computability).
origin: native
compute: finite M: true
engines: none
formal: mathlib IsDedekindFiniteMonoid, instIsDedekindFiniteMonoidOfFinite, instIsDedekindFiniteMonoid (commutative), instIsDedekindFiniteMonoidOfIsLeftCancelMul, instIsDedekindFiniteMonoidOfIsRightCancelMul
needs: 012.is-unit
test: 2×2 matrices over ℤ are Dedekind-finite. not: every monoid is.
from: ; Mathlib/Algebra/Group/Monoid.lean

### 012.divisibility
kind: method
statement: y |_l x iff x∈yM, y |_r x iff x∈My; preorders with least element 1; the L-, R-classes are the one-sided associates.
as-functor: 011.green-preorders reversed.
why: finite M or a division algorithm for decision (computability).
origin: derived 012.forget-to-semigroups 011.green-preorders
compute: free monoid: prefix and suffix tests; finite M
engines: Sage: divides (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/indexed_free_monoid.py)
formal: mathlib dvd_def (left divisibility) ; new for right divisibility
needs: 011.green-preorders
test: in F({a,b}), ab divides aba on the left. not: left divisibility is a partial order in every group.
from: ; Mathlib/Algebra/Group/Basic.lean

### 012.action
kind: comparison
statement: For M, functors BM→Set are left M-sets (X, M→End(X)); for general M this category has orbits as colimits and is the presheaf topos on BM^op. Over groups it is 074.
as-functor: M↦Fun(BM,Set), contravariant in M by restriction.
why: none
origin: native
compute: computable actions
engines: none
formal: mathlib MulAction.toEndHom
needs: 012.delooping 012.endomorphism-monoid
test: a (ℕ,+)-set is a set with a self-map. not: every orbit relation y∈Mx on an M-set is symmetric.
from: ; owner of group case is 074

### 012.free-submonoid
kind: theorem
statement: A submonoid N of F_Mon(S) is free iff it is stable: u,v,ux,xv∈N ⇒ x∈N. Then N∖{1} minus its products (N∖{1})² is a basis (a code). For any submonoid N of F_Mon(S) this set is the unique minimal generating set.
as-functor: statement on subobjects of free monoids.
why: the stability condition: ⟨a²,a³⟩⊂{a}* is not free (truth); finitely generated N for decision (computability).
origin: native
compute: Sardinas–Patterson algorithm for finite generating sets
engines: none
formal: new
needs: 012.free-monoid 012.submonoid
test: {a,ab,bb} generates a free submonoid. not: every submonoid of a free monoid is free.
from: ; Schützenberger criterion

### 012.semidirect-and-wreath
kind: constructor
statement: Semidirect product N⋊M for M acting on N by monoid endomorphisms and wreath product N≀(X,M), with units (1,1).
as-functor: 011.semidirect-product restricted to unital actions.
why: none
origin: derived 012.forget-to-semigroups 011.semidirect-product
compute: as there
engines: none
formal: mathlib SemidirectProduct, RegularWreathProduct (groups only, and the group acting on itself) ; new for monoids and an arbitrary set X
needs: 011.semidirect-product
test: S₂≀S₃ has order 48. not: (n,m)↦n is a homomorphism for every action.
from: ; Mathlib/GroupTheory/RegularWreathProduct.lean
