# 007-boolean-algebras: Boolean algebras
objects: a bounded distributive lattice B in which every x has a complement ¬x, with x ∧ ¬x = 0 and x ∨ ¬x = 1. ¬x is unique, so it is a property. The one-element algebra (0 = 1) is an object. Completeness and atoms are not assumed.
morphisms: maps preserving ∧, ∨, 0, 1; they then preserve ¬. Equivalently lattice maps with f(0)=0 and f(1)=1.
kind: both-none
paired-with: none
equality: elements of B by the presentation (equality of subsets for power sets, equality of canonical forms for free algebras); morphisms by values, or on generators; ideals and subalgebras as subsets.
forgets-to: 007.forget-to-heyting-algebras 007.forget-to-boolean-rings
parallel-routes: (007.forget-to-heyting-algebras then the forgetful functors to sets) and (007.forget-to-boolean-rings then to sets): cell 007.carrier-comparison

### 007.boolean-algebra
kind: constructor
statement: From a bounded distributive lattice in which every element has a complement; or from a set with ∧, ∨, ¬, 0, 1 satisfying the Boolean identities. Refuses when an element has no complement.
as-functor: object of BoolAlg, a full subcategory of HeytAlg and of BddDistLat.
why: none
origin: native
compute: finite: test. Infinite: supplied proof.
engines: none
formal: mathlib BoolAlg
needs: distributive-lattices.is-distributive bounded-lattices.is-complemented
test: divisors of 30. not: divisors of 12.
from: api:007-A03 leaf:007-r03; Mathlib Order/Category/BoolAlg.lean

### 007.power-set
kind: functor
statement: For any set X, 𝒫(X) with ∪, ∩, complement, ∅, X; for any map f : X → Y, the preimage f⁻¹ : 𝒫(Y) → 𝒫(X) is a Boolean homomorphism, and also preserves all unions and intersections.
as-functor: Sets^op → BoolAlg; faithful.
why: none
origin: native
compute: membership tests for decidable subsets; complete listing only for finite X.
engines: Sage: posets.BooleanLattice (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/poset_examples.html) for finite X
formal: mathlib typeToBoolAlgOp
needs: 007.boolean-algebra 001.powerset
test: f⁻¹(Y∖S) = X∖f⁻¹(S). not: f⁻¹ is a Boolean homomorphism only for finite X.
from: api:007-A01 leaf:007-r01 api:007-A04 leaf:007-r04 api:007-A05 leaf:007-r05; Mathlib Order/Category/BoolAlg.lean

### 007.forget-to-heyting-algebras
kind: functor
statement: BoolAlg ⊂ HeytAlg, full, with x ⇒ y = ¬x ∨ y; reflective by heyting-algebras.skeleton. Composing with the lattice functors gives BoolAlg → BddDistLat → BddLat, also full.
as-functor: fully faithful; creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib BoolAlg.hasForgetToHeytAlg
needs: 007.boolean-algebra heyting-algebras.implication
test: bounded lattice maps between Boolean algebras preserve ¬. not: every Heyting algebra is in the image.
from: api:007-A01 leaf:007-r01; Mathlib Order/Category/BoolAlg.lean

### 007.forget-to-boolean-rings
kind: functor
statement: B ↦ (B, x + y = (x∧¬y)∨(¬x∧y), x·y = x∧y, 0, 1), a commutative ring with x² = x; inverse x ∨ y = x + y + xy, ¬x = 1 + x. An equivalence with the full subcategory of commutative rings satisfying x² = x.
as-functor: BoolAlg → CommRing, fully faithful, image the Boolean rings.
why: none
origin: native
compute: immediate.
engines: Sage: BooleanPolynomialRing (https://doc.sagemath.org/html/en/reference/polynomial_rings/sage/rings/polynomial/pbori/pbori.html)
formal: mathlib boolRingCatEquivBoolAlg
needs: 007.boolean-algebra 007.symmetric-difference 020.hom
test: in 𝒫(X), {1,2}+{2,3} = {1,3}. not: ({1,2} under union as addition) is a ring.
from: ; Mathlib Algebra/Category/BoolRing.lean

### 007.carrier-comparison
kind: cell
statement: The Heyting and ring routes to Sets both return U(B) with the same functions; identity comparison.
as-functor: invertible 2-cell between functors BoolAlg → Sets.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: 007.forget-to-heyting-algebras 007.forget-to-boolean-rings
test: component at 𝒫(X) is the identity. not: the component is complementation.
from: ; owner of the diamond

### 007.complement
kind: map
statement: ¬ : U(B) → U(B), the unique complement; ¬¬x = x, x ≤ y ⇔ ¬y ≤ ¬x, ¬(x∧y) = ¬x∨¬y. On 𝒫(X) it is X∖S, so the ambient X is part of the object.
as-functor: natural automorphism of U on BoolAlg; an isomorphism B ≅ B^op natural in B.
why: none
origin: native
compute: as membership.
engines: none
formal: mathlib OrderIso.compl
needs: 007.boolean-algebra bounded-lattices.complement
test: ¬ is not the identity on 𝒫({1}). not: the complement of a finite subset of ℕ is finite.
from: api:007-A03 leaf:007-r03

### 007.meet-join-difference
kind: map
statement: x ∧ y and x ∨ y are those of order-lattices; x ∖ y = x ∧ ¬y, with x∖y the least z such that x ≤ y ∨ z. On 𝒫(X): intersection, union, set difference; empty join 0 and empty meet 1.
as-functor: natural transformations U² ⇒ U on BoolAlg.
why: none
origin: derived 007.forget-to-heyting-algebras order-lattices.lattice
compute: pointwise on membership.
engines: none
formal: mathlib sdiff_eq (the laws of Boolean difference)
needs: 007.complement order-lattices.lattice
test: {1,2,3}∖{2,5} = {1,3}. not: x∖y = y∖x.
from: api:007-A02 leaf:007-r02 api:007-A04 leaf:007-r04

### 007.symmetric-difference
kind: map
statement: x △ y = (x∖y) ∨ (y∖x) = (x∨y)∖(x∧y); associative with unit 0 and x △ x = 0. It is the addition of 007.forget-to-boolean-rings.
as-functor: natural transformation U² ⇒ U.
why: none
origin: derived 007.meet-join-difference 007.forget-to-heyting-algebras
compute: pointwise.
engines: none
formal: mathlib symmDiff
needs: 007.meet-join-difference
test: {1,2} △ {2,3} = {1,3}. not: {1,2} △ {2,3} = {1,2,3}.
from: api:007-A02 leaf:007-r02

### 007.subset-relation
kind: map
statement: x ≤ y ⇔ x ∧ y = x ⇔ x ∖ y = 0 ⇔ ¬x ∨ y = 1; on 𝒫(X) it is S ⊆ T. It is 008.le of the underlying poset.
as-functor: U² → Ω, lax natural.
why: none
origin: derived 007.forget-to-heyting-algebras 008.le
compute: decidable for finite and for symbolic sets with decidable emptiness; not for arbitrary decidable subsets of ℕ.
engines: none
formal: mathlib himp_eq_top_iff (and its dual for the difference)
needs: 007.meet-join-difference 008.le
test: {1} ⊆ {1,2}. not: {1,2} ⊆ {2,3}.
from: api:007-A02 leaf:007-r02

### 007.finite-cofinite
kind: constructor
statement: For a set X, the subalgebra of 𝒫(X) of subsets S with S or X∖S finite. The finite subsets alone are closed under ∪, ∩, ∖ but have a complement in the algebra only through their cofinite partners; for infinite X the finite subsets are not an object.
as-functor: functor on sets and finite-to-one maps by preimage.
why: finiteness of S or its complement is the definition; X itself is any set.
origin: native
compute: exact for X with decidable equality: a finite list and one bit.
engines: none
formal: mathlib Booleanisation, Booleanisation.liftLatticeHom (for infinite X the Boolean algebra that Finset X generates, as an abstract algebra; for finite X it is twice too large) ; new for the subalgebra of Set X as a BooleanSubalgebra
needs: 007.power-set
test: ℕ∖{3} is an element for X = ℕ. not: the even numbers are an element for X = ℕ.
from: api:007-A06 leaf:007-r06

### 007.symbolic-subsets
kind: constructor
statement: For an ambient set X and a family 𝓕 of named subsets, the subalgebra of 𝒫(X) generated by 𝓕: finite Boolean combinations. The ambient X and the inclusion in 𝒫(X) are kept, so equal expressions denote the same subset.
as-functor: Boolean image of the free algebra on 𝓕 in 𝒫(X).
why: finite combinations are what "generated subalgebra" means.
origin: native
compute: equality is decidable when emptiness of finite intersections of members of 𝓕 and complements is; for example intervals with rational ends.
engines: none
formal: mathlib BooleanSubalgebra.closure
needs: 007.power-set 007.free
test: generated by [0,1] and [1/2,2] in ℝ contains [0,1/2). not: it contains {0}.
from: api:007-A06 leaf:007-r06

### 007.limit
kind: universal
statement: Limits of Boolean algebras are set limits with componentwise operations: products of any size, equalizers, pullbacks; the terminal object has 0 = 1. Mediators are unique.
as-functor: created by the forgetful functor to Sets.
why: none
origin: derived heyting-algebras.limit 007.forget-to-heyting-algebras
compute: as order-lattices.limit.
engines: none
formal: new limits in BoolAlg
needs: heyting-algebras.limit 007.forget-to-heyting-algebras
test: 𝒫(X) = ∏_X {0,1}. not: the 3-chain is an equalizer of Boolean maps.
from: ; survey 2.3

### 007.colimit
kind: universal
statement: Colimits exist. The coproduct B * C is generated by the images of B and C; if 0≠1 in both, they are copies of B and C with b ∧ c ≠ 0 for b, c ≠ 0, and if 0=1 in one of them B * C is trivial; as rings it is B ⊗_{𝔽₂} C. The initial object is {0,1}. Unique Boolean mediators.
as-functor: left adjoint to constant diagrams.
why: none
origin: native
compute: finite: dual to products of atom sets. Presented: word problem decidable for finite presentations.
engines: none
formal: mathlib boolRingCatEquivBoolAlg with CommRingCat.coproductCocone (the coproduct of the commutative rings, as a tensor product over ℤ) ; new for colimits of BoolAlg and the embedding of the factors
needs: 007.quotient 007.free
test: 𝒫(X) * 𝒫(Y) ≅ 𝒫(X×Y) for finite X, Y. not: 𝒫(ℕ) * 𝒫(ℕ) ≅ 𝒫(ℕ×ℕ).
from: ; survey 2.4

### 007.free
kind: functor
statement: The free Boolean algebra on a set X: propositional formulas in X modulo logical equivalence. Boolean maps out are functions X → U(B), uniquely. For |X| = n it has 2^(2^n) elements; its Stone space is {0,1}^X.
as-functor: Sets → BoolAlg, left adjoint to the forgetful functor.
why: none
origin: native
compute: equality decidable (equivalence of formulas, coNP-complete).
engines: SymPy: sympy.logic.inference.satisfiable (https://docs.sympy.org/latest/modules/logic.html) ; Sage: propcalc.formula (https://doc.sagemath.org/html/en/reference/logic/sage/logic/propcalc.html)
formal: new free Boolean algebra
needs: 007.boolean-algebra 001.map
test: on 2 generators: 16 elements. not: on 2 generators: 8 elements.
from: ; survey 2.8

### 007.normal-forms
kind: map
statement: For a free algebra on finitely many ordered generators: the full disjunctive normal form (set of satisfying assignments), full conjunctive normal form, and algebraic normal form (𝔽₂-polynomial with multilinear terms). Each is a bijection with U(B). Minimal DNF or CNF is not unique.
as-functor: bijections natural in the set of generators under injections; ANF is the isomorphism with 𝔽₂[X]/(x²−x).
why: finitely many variables occur in each formula, so any generator set is allowed.
origin: native
compute: exponential in the number of variables that occur.
engines: SymPy: sympy.logic.boolalg.to_cnf, to_dnf, to_anf, ANFform, SOPform, POSform, simplify_logic (https://docs.sympy.org/latest/modules/logic.html)
formal: new normal forms of propositional formulas
needs: 007.free 022.polynomial-ring
test: ANF of p ∨ q is p + q + pq. not: ANF of p ∨ q is p + q.
from: ; SymPy logic.boolalg

### 007.evaluation
kind: map
statement: For φ in the free algebra on X and an assignment a : X → {0,1}, the value φ(a); more generally any X → U(B) gives a value in B. φ is satisfiable iff φ ≠ 0, valid iff φ = 1.
as-functor: the counit of the free–forgetful adjunction; Hom(Free X, {0,1}) = {0,1}^X.
why: none
origin: derived 007.free 007.free
compute: evaluation linear time; satisfiability NP-complete, decidable.
engines: SymPy: sympy.logic.boolalg.truth_table (https://docs.sympy.org/latest/modules/logic.html)
formal: new evaluation map
needs: 007.free
test: (p ∧ ¬q)(1,0) = 1. not: p ∧ ¬p is satisfiable.
from: ; SymPy logic

### 007.ideal
kind: constructor
statement: Ideals of B are the order-lattices.ideals of its lattice, equivalently ring ideals of the Boolean ring. For a proper ideal the conditions prime, maximal and "x ∈ I or ¬x ∈ I for all x" coincide. Ultrafilters are the complements of the prime ideals.
as-functor: Idl : BoolAlg → Frm; contravariant on prime ideals.
why: none
origin: derived order-lattices.ideals 007.forget-to-heyting-algebras
compute: principal ideals: decidable. Non-principal ultrafilters: choice only.
engines: none
formal: mathlib Order.Ideal.IsPrime, Order.Ideal.IsPrime.isMaximal, Order.Ideal.isPrime_iff_mem_or_compl_mem, Order.Ideal.IsPrime.compl_filter (the coincidence of the conditions and the complementary filter) ; new for the bijection with the ideals of the Boolean ring
needs: order-lattices.ideals order-lattices.is-prime-ideal
test: {S ⊆ ℕ : S finite} is an ideal of 𝒫(ℕ). not: that ideal is prime.
from: ; Mathlib Order/PrimeIdeal.lean

### 007.quotient
kind: universal
statement: B/I with x ~ y iff x △ y ∈ I; a Boolean map killing I factors uniquely. Every congruence of a Boolean algebra has this form with I the class of 0.
as-functor: coequalizers of kernel pairs in BoolAlg; the ring quotient of the Boolean ring.
why: none
origin: derived 022.quotient 007.forget-to-boolean-rings
compute: decidable when membership in I is.
engines: none
formal: mathlib LatticeCon (congruences of a lattice, without the quotient lattice), boolRingCatEquivBoolAlg with Ideal.Quotient.commRing (the quotient on the ring side) ; new for the quotient Boolean algebra and the description of congruences by ideals
needs: 007.symmetric-difference 007.ideal
test: 𝒫({1,2,3})/𝒫({3}) ≅ 𝒫({1,2}). not: 𝒫(ℕ)/finite has atoms.
from: ; universal algebra

### 007.subalgebra
kind: constructor
statement: Subsets closed under ∧, ∨, ¬ and containing 0, 1; generated subalgebra of S = finite joins of finite meets of elements of S and complements. A sublattice with other bounds is not a subalgebra.
as-functor: subobjects in BoolAlg; closure left adjoint to inclusion.
why: finite joins and meets: definition, the operations are finitary; the subalgebra may be infinite.
origin: native
compute: finite generating set gives a finite subalgebra, at most 2^(2^n) elements.
engines: none
formal: mathlib BooleanSubalgebra, BooleanSubalgebra.closure, MeasureTheory.mem_generateSetAlgebra_elim (the finite unions of finite intersections, for 𝒫(X)) ; new for the normal form of the generated subalgebra of a general B
needs: 007.boolean-algebra
test: {∅,{1},{2,3},X} in 𝒫({1,2,3}). not: {∅,{1}} is a subalgebra of 𝒫({1,2,3}).
from: ; Mathlib Order/BooleanSubalgebra.lean

### 007.atoms
kind: map
statement: At(B): minimal elements among x ≠ 0; x is an atom iff x is join-irreducible iff ↑x is an ultrafilter. B is atomic if every x ≠ 0 is above an atom, atomless if there are none; both properties can fail.
as-functor: Core(BoolAlg) → Sets.
why: none
origin: derived bounded-posets.atoms bounded-lattices.forget-to-bounded-posets
compute: finite B: listed. Infinite: undecidable in general.
engines: Sage: FiniteLatticePoset.is_atomic, is_coatomic (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Macaulay2: Posets::isAtomic (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) (Sage and Macaulay2 use atomic for "every element is a join of atoms")
formal: mathlib IsAtomic, IsAtomistic
needs: bounded-posets.atoms 007.boolean-algebra
test: atoms of 𝒫(X) are the singletons. not: the clopen subsets of the Cantor set have an atom.
from: m:orders:is_atomic m:orders:is_coatomic

### 007.complete-atomic-duality
kind: functor
statement: B is isomorphic to a power set iff B is complete and atomic; then B ≅ 𝒫(At B) by x ↦ {atoms ≤ x}. X ↦ 𝒫(X) is an equivalence between Sets^op and complete atomic Boolean algebras with maps preserving all joins and meets.
as-functor: equivalence Sets^op ≃ CABA (Lindenbaum–Tarski).
why: none
origin: native
compute: finite B.
engines: none
formal: mathlib CompleteAtomicBooleanAlgebra, CompleteAtomicBooleanAlgebra.toSetOfIsAtom (the isomorphism with the power set of the atoms) ; new for the equivalence of categories
needs: 007.atoms 007.power-set
test: 𝒫(ℕ) ↔ ℕ. not: every complete Boolean algebra is a power set (regular open sets of ℝ).
from: ; mathematics

### 007.finite-duality
kind: functor
statement: Every finite Boolean algebra is 𝒫 of its set of atoms; so |B| = 2^n, and FinBoolAlg^op ≃ FinSets by At and 𝒫. A Boolean map f : B → C corresponds to the map At(C) → At(B) sending c to the atom b with c ≤ f(b).
as-functor: equivalence, restriction of 007.complete-atomic-duality and of 007.stone-duality.
why: finiteness: truth, infinite B need not be complete or atomic.
origin: native
compute: both directions.
engines: none
formal: mathlib fintypeToFinBoolAlgOp (the functor 𝒫) ; new for its inverse At and the equivalence
needs: 007.complete-atomic-duality
test: divisors of 30 ↔ {2,3,5}. not: a Boolean algebra with 6 elements exists.
from: ; Mathlib Order/Category/FinBoolAlg.lean

### 007.stone-duality
kind: functor
statement: St(B): ultrafilters of B with basic clopens {U : x ∈ U}, a compact totally disconnected Hausdorff space; B ≅ Clop(St B) and X ≅ St(Clop X). BoolAlg^op ≃ Stone spaces with continuous maps, for all B, using the prime ideal theorem.
as-functor: equivalence BoolAlg^op ≃ Stone; St(f) = f⁻¹.
why: none
origin: native
compute: finite B: discrete set of atoms. Countable presented B: closed subset of {0,1}^ℕ given by relations.
engines: none
formal: new Stone duality; Mathlib has Stone-type spaces as Profinite and TopologicalSpace.Clopens
needs: 007.ideal stone-spaces.clopens
test: St(finite–cofinite algebra of ℕ) = one-point compactification of ℕ. not: St(𝒫(ℕ)) = ℕ discrete.
from: ; survey 2.8

### 007.completion
kind: constructor
statement: The Dedekind–MacNeille completion of the poset B is a complete Boolean algebra B̄, with B → B̄ a Boolean embedding preserving all existing joins and meets; it is the regular open algebra of St(B).
as-functor: Core(BoolAlg) → complete Boolean algebras; not functorial on all Boolean maps.
why: none
origin: derived 008.dedekind-macneille 007.forget-to-heyting-algebras
compute: finite B: B̄ = B.
engines: none
formal: mathlib DedekindCut, DedekindCut.principalEmbedding_trans_factorEmbedding (the completion of the poset) ; new for its Boolean algebra structure and the comparison with regular open sets (Heyting.Regular.instBooleanAlgebra on the open sets)
needs: 008.dedekind-macneille 007.boolean-algebra
test: completion of the finite–cofinite algebra of X is 𝒫(X). not: the completion of the clopen algebra of the Cantor set is atomic.
from: ; Halmos

### 007.image-of-subsets
kind: theorem
statement: For the inclusion j of a subset Y ⊆ X, S ↦ S ∩ Y is a Boolean map 𝒫(X) → 𝒫(Y), while S ↦ S is a map 𝒫(Y) → 𝒫(X) preserving ∪, ∩, ∖, ∅ but not 1 or ¬. Direct image along any f preserves ∪ and ∅ only.
as-functor: f_! ⊣ f⁻¹ ⊣ f_* on 𝒫, only f⁻¹ is an arrow of BoolAlg for every f.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib Set.preimage_inter, Set.preimage_union, Set.preimage_compl, Set.image_union, Set.image_empty, Set.image_inter (injective maps), Set.image_sdiff (injective maps)
needs: 007.power-set preorders.galois-connection
test: f({1}∩{2}) = ∅ ⊆ f({1})∩f({2}) for f constant. not: direct image preserves ∩ for a constant f on {1,2}.
from: api:007-A05 leaf:007-r05
