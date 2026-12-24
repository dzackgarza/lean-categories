# 010-magmas: Magmas
objects: a set X with a map m: X×X→X, written xy; no law is assumed and X may be empty
morphisms: maps f with f(xy)=f(x)f(y)
kind: both-none
paired-with: none
equality: elements: equality of X (decidable iff X has decidable equality); morphisms: equality of underlying maps, decidable if the source has a finite generating set and the target has decidable equality; submagmas and congruences: equality as subsets of X and of X×X, decidable for finite X; isomorphism: 010.is-isomorphic, decidable for finite magmas
forgets-to: 010.forget-to-sets
parallel-routes: none

### 010.magma
kind: constructor
statement: For a set X and any map m: X×X→X, (X,m) is a magma. A finite magma with a chosen enumeration of X is the same as an n×n table with entries in {0,…,n-1}; the table belongs to the enumerated magma, not to the magma.
as-functor: object part of the equivalence between magmas and algebras of the endofunctor X↦X×X on Set; a bijection X≅Y transports m to Y functorially on Core(Set).
why: none
origin: native
compute: every set with a computable operation; from a table, look-up
engines: GAP: MagmaByMultiplicationTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/grptbl.gd)
formal: mathlib MagmaCat.of (Mathlib/Algebra/Category/Semigrp/Basic.lean)
needs: 001.product 001.map
test: the table on {0,1} with xy=1-x is a magma and (00)0=0, 0(00)=1. not: (00)0=0(00) in it.
from: api:010-A01 leaf:010-r01 cat:magmas:Magmas ; survey 3.1

### 010.op
kind: method
statement: For M=(X,m) the operation U(M)×U(M)→U(M), (x,y)↦xy.
as-functor: natural transformation U×U⇒U of functors Mag→Set; naturality is the homomorphism law.
why: none
origin: native
compute: every magma with computable operation; the stored map
engines: GAP: Product (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd)
formal: mathlib MulHom.map_mul (the naturality; the operation itself is the class Mul)
needs: 010.magma 001.product
test: for f a homomorphism f(op(x,y))=op(f(x),f(y)). not: x↦x+1 on (ℤ,+) is natural for +.
from: api:010-A02 leaf:010-r02 api:010-A03 leaf:010-r03 op:magmas:Magmas.ParentMethods.product

### 010.forget-to-sets
kind: functor
statement: U: Mag→Set, (X,m)↦X, f↦f. It is faithful, reflects isomorphisms, creates limits and filtered colimits, and is not full.
as-functor: a functor; faithful and conservative.
why: none
origin: native
compute: all magmas; identity on data
engines: none
formal: mathlib MagmaCat.forgetReflectsIsos
needs: 010.magma 001.map
test: a bijective homomorphism has a homomorphic inverse. not: every map of underlying sets lies in the image of U on (ℤ,+)→(ℤ,+).
from: api:010-A02 leaf:010-r02 cat:magmas:Magmas

### 010.hom
kind: constructor
statement: Given magmas M,N and a map f: U(M)→U(N) with f(xy)=f(x)f(y) for all x,y, the morphism f: M→N; identities and composites of maps with this law satisfy it.
as-functor: the equalizer in Set of the two maps N^M ⇉ N^(M×M), f↦f∘m_M and f↦m_N∘(f×f); gives Hom_Mag as a subset of the set of maps.
why: none
origin: native
compute: the law is checked on a finite M in |M|² products; for infinite M it is input evidence, or follows from 010.free-adjunction when f is given on free generators
engines: GAP: MagmaHomomorphismByFunctionNC (https://github.com/gap-system/gap/blob/v4.14.0/lib/mgmhom.gd)
formal: mathlib MulHom
needs: 010.op 001.hom-set
test: x↦-x is an endomorphism of (ℤ,+). not: x↦x² is an endomorphism of (ℤ,+).
from: api:010-A01 leaf:010-r01 api:010-A04 leaf:010-r04 api:010-A05 leaf:010-r05 ; survey 3.1 (the GAP constructor does not check the law)

### 010.hom-set
kind: method
statement: Hom_Mag(M,N), the set of homomorphisms, with evaluation Hom_Mag(M,N)×U(M)→U(N) and composition.
as-functor: a functor Mag^op×Mag→Set with a mono into 001.hom-set after U.
why: finiteness of M and N is only for listing: Hom(free magma on one generator, N)≅U(N) is infinite for infinite N (computability).
origin: native
compute: finite M,N: backtrack over images of a generating set of M, checking the table
engines: none
formal: new subset of 001.hom-set cut out by 010.hom
needs: 010.hom 001.hom-set
test: |Hom_Mag((ℤ/2,+),(ℤ/2,+))|=2. not: it is 4.
from: api:010-A05 leaf:010-r05

### 010.is-homomorphism
kind: decision
statement: For magmas M,N and a map f of underlying sets, the proposition ∀x,y f(xy)=f(x)f(y).
as-functor: the predicate on Hom_Set(U(M),U(N)) whose extent is Hom_Mag(M,N); natural for precomposition and postcomposition with homomorphisms.
why: finiteness of M and decidable equality of N are for decidability: for an M given by an oracle infinitely many pairs must be checked (computability).
origin: native
compute: finite M, N with decidable equality; |M|² comparisons, or the products by a generating set alone when M and N are both semigroups
engines: none
formal: new Decidable instance over Fintype from the statement of MulHom.map_mul
needs: 010.hom
test: the map ℤ/4→ℤ/2, x↦x mod 2, is additive. not: ℤ/2→ℤ/4 with 0↦0,1↦1 is additive.
from: api:010-A04 leaf:010-r04

### 010.is-isomorphic
kind: decision
statement: M≅N iff there is a bijective homomorphism; the decision returns one when it exists. Isomorphism is never reported as equality of magmas.
as-functor: the relation "same component" on Core(Mag); invariant under isomorphism in both variables.
why: finiteness for decidability: isomorphism of finitely presented magmas satisfying the group laws contains the undecidable isomorphism problem for groups (computability).
origin: native
compute: finite magmas; backtrack over bijections with invariants (number of idempotents, orbit types)
engines: GAP Semigroups: IsomorphismSemigroups (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/isomorph.gd)
formal: mathlib MulEquiv (the data; the decision is new over Fintype)
needs: 010.hom-set
test: the 4 constant tables on {0,1,2,3} are pairwise isomorphic. not: left-zero and right-zero magmas on two elements are isomorphic.
from: api:010-A05 leaf:010-r05

### 010.term-evaluation
kind: method
statement: For a parenthesized word t over U(M) (an element of the free magma on U(M)) its value in M, defined by ev(leaf x)=x, ev(t·u)=ev(t)ev(u).
as-functor: the counit F U⇒id_Mag of 010.free-adjunction, natural in M.
why: none
origin: derived 010.forget-to-sets 010.free-adjunction
compute: every magma with computable operation; recursion on the tree
engines: GAP: MappedWord (https://github.com/gap-system/gap/blob/v4.14.0/lib/word.gd)
formal: mathlib FreeMagma.lift
needs: 010.free-adjunction 010.op
test: in (ℤ,−), ev((5·3)·1)=1 and ev(5·(3·1))=3. not: ev depends only on the word 5,3,1.
from: api:010-A03 leaf:010-r03

### 010.product
kind: universal
statement: For any family (M_i)_{i∈I} the magma ∏M_i on ∏U(M_i) with (x_i)(y_i)=(x_i y_i), projections π_i, and for f_i: L→M_i the unique (f_i): L→∏M_i with π_i∘(f_i)=f_i. I empty gives the one-element magma, the terminal object.
as-functor: a functor Mag^I→Mag right adjoint to the diagonal; U preserves it by the identity.
why: none
origin: derived 010.forget-to-sets 001.product
compute: finite I, or lazily coordinatewise for any I; each coordinate is a call of the factor
engines: GAP: DirectProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd)
formal: mathlib Pi.instMul (the operation; the cone is new in MagmaCat)
needs: 010.op 001.product
test: |C×C|=4 for a 2-element magma C, and (x,y)(x',y')=(xx',yy'). not: π_1((x,y)(x',y'))=x for all x,x' in (ℤ,+)².
from: api:010-A05 leaf:010-r05 cat:magmas:Magmas.CartesianProducts op:magmas:Magmas.CartesianProducts.ParentMethods.product cat:magmas:Magmas.Commutative.CartesianProducts

### 010.terminal
kind: universal
statement: The one-element magma 1; for every M a unique M→1.
as-functor: the constant functor; limit of the empty diagram.
why: none
origin: derived 010.forget-to-sets 001.terminal
compute: all magmas
engines: none
formal: new PUnit with its Mul in MagmaCat
needs: 001.terminal
test: Hom_Mag((ℤ,+),1) has one element. not: Hom_Mag(1,(ℤ_{>0},+)) is nonempty (it is the set of idempotents).
from: api:010-A05 leaf:010-r05

### 010.equalizer
kind: universal
statement: For f,g: M⇉N the submagma E={x : f(x)=g(x)} with inclusion; every h with fh=gh factors uniquely.
as-functor: right adjoint to the constant-diagram functor on parallel pairs; computed on U.
why: decidable equality of N is only for deciding membership in E (computability).
origin: derived 010.forget-to-sets 001.equalizer
compute: membership whenever N has decidable equality; a list of E when M is finite
engines: none
formal: mathlib MulHom.eqLocus
needs: 010.hom 001.equalizer
test: for id and x↦-x on (ℤ,+), E={0}. not: E of two homomorphisms is always nonempty (n↦n and n↦2n on (ℤ_{>0},+)).
from: api:010-A05 leaf:010-r05

### 010.limit
kind: theorem
statement: U: Mag→Set creates all small limits: the limit set carries exactly one operation for which the legs are homomorphisms, and it is the limit in Mag. In particular pullbacks {(x,y): f(x)=g(y)}.
as-functor: Mag has all small limits and U is continuous; monadicity of U gives the creation.
why: none
origin: native
compute: finite diagrams of magmas with decidable equality: membership and operation; listing for finite carriers
engines: none
formal: new in MagmaCat; pattern MonCat.forget_createsLimits
needs: 001.limit 010.op
test: the pullback of ℤ/4→ℤ/2←ℤ/4 (reduction, addition) has 8 elements. not: it has 16.
from: api:010-A05 leaf:010-r05

### 010.submagma
kind: constructor
statement: A subset S⊆U(M) with x,y∈S⇒xy∈S, with its operation and inclusion S→M; the empty subset is a submagma. Submagmas of M form a complete lattice with intersection as meet.
as-functor: the poset-valued functor Sub: Mag^op→Poset by preimage; subobjects of M in Mag correspond to submagmas.
why: none
origin: native
compute: closure is decidable for finite S inside a magma with decidable equality
engines: GAP: Submagma (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd)
formal: mathlib Subsemigroup
needs: 010.op 001.powerset
test: the even integers form a submagma of (ℤ,+). not: the odd integers do.
from: ; survey 3.1

### 010.generated-submagma
kind: method
statement: For a map a: S→U(M), ⟨a⟩ is the smallest submagma containing the image; it equals the image of F_Mag(S)→M, the set of values of all parenthesized words in the a(s).
as-functor: closure operator on subsets of U(M), left adjoint of the inclusion Sub(M)→P(U(M)); f(⟨a⟩)=⟨f∘a⟩ for homomorphisms f.
why: finiteness of the closure for listing: ⟨1⟩ in (ℤ,+) is infinite (computability). Membership is undecidable in general, already for finitely generated submonoids of 3×3 integer matrices.
origin: native
compute: enumerable whenever the operation is computable and S enumerable; a terminating list when ⟨a⟩ is finite and equality decidable, by closure under products
engines: GAP: Submagma (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd) ; GAP: ClosureMagmaDefault (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gi)
formal: mathlib Subsemigroup.closure
needs: 010.submagma 010.free-adjunction
test: in (ℤ/6,+), ⟨2⟩={0,2,4}. not: ⟨2,3⟩={0,2,3,4}.
from: cat:finitely_generated_magmas:FinitelyGeneratedMagmas op:finitely_generated_magmas:FinitelyGeneratedMagmas.ParentMethods.magma_generators op:magmas:Magmas.SubcategoryMethods.FinitelyGenerated op:magmas:Magmas.SubcategoryMethods.FinitelyGeneratedAsMagma

### 010.finitely-generated
kind: decision
statement: M is finitely generated iff some finite subset generates it. This is existence; a chosen finite family is an object of generated-semigroups or its magma analogue (S,F_Mag(S)→M surjective).
as-functor: a full subcategory of Mag closed under quotients; not closed under submagmas.
why: finiteness of the generating family is the definition (truth); the property is genuinely restrictive since (ℚ,+) fails it.
origin: native
compute: trivially true for finite M; for an infinite M given by an oracle not decidable
engines: GAP: IsFinitelyGeneratedMagma (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd)
formal: mathlib Subsemigroup.closure (generation) ; new for the predicate: a finite set S with Subsemigroup.closure S = ⊤ ; Mathlib has only the monoid analogue Monoid.FG
needs: 010.generated-submagma
test: (ℤ_{>0},+) is generated by 1. not: (ℤ_{>0},·) is finitely generated.
from: cat:finitely_generated_magmas:FinitelyGeneratedMagmas

### 010.image
kind: universal
statement: Every f: M→N factors as M→im f→N, a surjective homomorphism followed by the inclusion of the submagma f(M); the factorization is unique up to unique isomorphism and stable under pullback.
as-functor: the regular image functor Arr(Mag)→Mag; surjections are exactly the regular epimorphisms.
why: none
origin: derived 010.forget-to-sets 001.image
compute: finite M: the set of values; membership in f(M) otherwise only semi-decidable
engines: none
formal: mathlib MulHom.srange
needs: 010.submagma 001.image
test: the image of ×2 on (ℤ/6,+) has 3 elements. not: every epimorphism of semigroups is surjective ((ℤ_{>0},·)→(ℚ_{>0},·) is epic).
from: api:010-A05 leaf:010-r05

### 010.congruence
kind: constructor
statement: An equivalence relation ~ on U(M) with x~x', y~y' ⇒ xy~x'y'; equivalently a submagma of M×M that is an equivalence relation. Congruences form a complete lattice Con(M).
as-functor: Con: Mag^op→Poset by pullback along f×f.
why: none
origin: native
compute: finite M: the condition on pairs, enough to test one-sided translations of a generating set of pairs
engines: GAP: MagmaCongruenceByGeneratingPairs (https://github.com/gap-system/gap/blob/v4.14.0/lib/mgmcong.gd)
formal: mathlib Con
needs: 010.op 001.product
test: x≡y mod 3 is a congruence of (ℤ,+) and of (ℤ,·). not: "x=y or x=-y" is a congruence of (ℤ,+).
from: ; survey 3.1

### 010.generated-congruence
kind: method
statement: For a relation R⊆U(M)² the smallest congruence containing R. It is the equivalence closure of the closure of R under left and right translations by elements of M.
as-functor: left adjoint of the inclusion of Con(M) into relations on U(M).
why: finiteness of M is for termination: for free M it contains the word problem of finitely presented semigroups (computability).
origin: native
compute: finite M: union-find closed under translations by all elements (by generators suffices when M is associative); in general the relation is recursively enumerable if R is
engines: GAP: MagmaCongruenceByGeneratingPairs (https://github.com/gap-system/gap/blob/v4.14.0/lib/mgmcong.gd)
formal: mathlib conGen
needs: 010.congruence
test: on (ℤ/6,+) the pair (0,2) generates congruence mod 2 with 2 classes. not: it generates mod 3.
from: ; survey 3.1 row "Congruence generated by pairs"

### 010.quotient
kind: universal
statement: For ~∈Con(M) the magma M/~ with [x][y]=[xy], projection q, and for every f: M→N with x~y⇒f(x)=f(y) a unique f̄ with f̄q=f.
as-functor: coequalizer of the two projections ~⇉M; functorial on pairs (M,~) and relation-preserving homomorphisms.
why: a decidable congruence is needed only to compare classes (computability).
origin: native
compute: operation on representatives always; equality of classes when ~ is decidable
engines: GAP: NaturalHomomorphismByNormalSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd)
formal: mathlib Con.Quotient, Con.mul ; new for the universal map in magmas ; Con.lift is the case of monoids
needs: 010.congruence 001.quotient
test: (ℤ,+)/(≡ mod 5) has 5 elements and [3][4]=[2]. not: the quotient of (ℤ,+) by the equivalence relation x²=y² carries a well-defined [x][y]=[x+y].
from: cat:semigroups:Semigroups.Quotients

### 010.kernel-congruence
kind: comparison
statement: For f: M→N, ker f={(x,y): f(x)=f(y)} is a congruence and M/ker f→im f is an isomorphism. The lattice of congruences of M/~ is the interval of Con(M) above ~.
as-functor: natural isomorphism coim⇒im on Arr(Mag); it exists because Mag is regular (exact).
why: none
origin: native
compute: finite M: hash the values
engines: none
formal: mathlib Con.ker, Con.quotientKerEquivRange (monoids), Con.correspondence ; new for the isomorphism M/ker f→im f of magmas
needs: 010.quotient 010.image
test: for ℤ→ℤ/4, ker is congruence mod 4. not: f is injective whenever ker f relates no two idempotents.
from: ; Mathlib/GroupTheory/Congruence/Basic.lean

### 010.coequalizer
kind: universal
statement: For f,g: L⇉M the quotient of M by the congruence generated by the pairs (f(z),g(z)); every h with hf=hg factors uniquely.
as-functor: left adjoint to the constant-diagram functor on parallel pairs. U does not preserve it.
why: finiteness is for termination of 010.generated-congruence (computability).
origin: native
compute: finite M; f(z),g(z) for z in a generating set of L suffice
engines: none
formal: new 010.generated-congruence and 010.quotient
needs: 010.generated-congruence 010.quotient
test: the coequalizer of 0 and x↦2x on (ℤ,+) has 2 elements. not: it equals the coequalizer of underlying sets, which has infinitely many odd classes.
from: ; survey 3.1

### 010.coproduct
kind: universal
statement: For magmas M_i the magma ∐M_i of fully reduced trees over ⊔U(M_i) (no node has two leaves of the same M_i), with product grafting followed by evaluation of a new reducible root; injections are embeddings and compatible homs f_i extend uniquely.
as-functor: left adjoint to the diagonal Mag→Mag^I. U does not preserve it.
why: none
origin: native
compute: all families of computable magmas with decidable membership in the summand; normal form is unique since the reduction is terminating and confluent
engines: none
formal: new quotient of FreeMagma on a sigma type
needs: 010.free-adjunction 010.quotient
test: 1⊔1 is infinite. not: it has 2 elements.
from: ; Mathlib/Algebra/Free.lean

### 010.colimit
kind: theorem
statement: Mag has all small colimits: coproduct followed by the coequalizer of the generated congruence. For filtered diagrams U creates them: classes [x_i][y_j]=[x_k y_k] for k above i,j.
as-functor: colim: Mag^J→Mag left adjoint to the constant functor; commutes with U for filtered J.
why: filteredness is needed for U to preserve the colimit: 1⊔1 is infinite (truth).
origin: native
compute: filtered: operation always, equality semi-decidable from an enumerated J; finite diagrams of finite magmas: not terminating in general since coproducts are infinite
engines: none
formal: new in MagmaCat; pattern MonCat.FilteredColimits.colimitCocone
needs: 010.coproduct 010.coequalizer 001.colimit
test: the colimit of ℤ/2→ℤ/4→ℤ/8→… under multiplication by 2 is ℤ[1/2]/ℤ. not: it is finite.
from: ; survey 1.11

### 010.free-magma
kind: functor
statement: F_Mag: Set→Mag, S↦ binary trees with leaves labelled by S, product grafting; F(k) relabels leaves. |t|= number of leaves is a homomorphism to (ℤ_{>0},+) and the trees with n leaves are Catalan(n-1)·|S|^n in number for finite S.
as-functor: a functor Set→Mag; F(∅)=∅.
why: none
origin: native
compute: every S with decidable equality; equality is structural
engines: GAP: FreeMagma (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd)
formal: mathlib FreeMagma
needs: 010.magma
test: for S={x} there are 5 trees with 4 leaves. not: (xx)x=x(xx).
from: api:010-A06 leaf:010-r06 ; survey 3.1

### 010.free-adjunction
kind: universal
statement: Hom_Mag(F_Mag(S),M)≅Hom_Set(S,U(M)): unit s↦leaf s; the transpose of a: S→U(M) evaluates trees by M's operation; triangle identities.
as-functor: adjunction F_Mag⊣U, natural in S and M; U is monadic, so Mag is the category of algebras of the tree monad.
why: none
origin: native
compute: every S and computable M; recursion on the tree
engines: GAP: MappedWord (https://github.com/gap-system/gap/blob/v4.14.0/lib/word.gd)
formal: mathlib FreeMagma.lift
needs: 010.free-magma 010.forget-to-sets
test: the extension of x↦1 to (ℤ,+) sends every tree to its number of leaves. not: there are two different extensions of x↦1.
from: api:010-A06 leaf:010-r06

### 010.opposite
kind: functor
statement: M^op has the same set and x·^op y=yx.
as-functor: an involutive automorphism of Mag over Set: op∘op=id and U∘op=U by identity components.
why: none
origin: native
compute: all
engines: GAP Semigroups: DualSemigroup (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/dual.gd)
formal: mathlib MulOpposite
needs: 010.op
test: the opposite of a left-zero magma (xy=x) is right-zero. not: M≅M^op for every M (left-zero on two elements).
from: ; Mathlib/Algebra/Opposites.lean

### 010.is-commutative
kind: decision
statement: ∀x,y xy=yx. Commutative magmas form a full reflective subcategory CMag, closed under all limits; the reflection divides by the congruence generated by (xy,yx).
as-functor: a full replete inclusion CMag→Mag with left adjoint; the property is invariant under isomorphism.
why: finite M for decision: an oracle for infinite M can hide a pair (computability).
origin: native
compute: finite M: table symmetric, or generators only when M is a semigroup
engines: GAP: IsCommutative (https://github.com/gap-system/gap/blob/v4.14.0/lib/field.gd) ; Sage: is_commutative (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/magmas.py)
formal: mathlib CommMagma
needs: 010.op 010.generated-congruence
test: (ℤ,+) is commutative. not: 2×2 matrices over 𝔽₂ under multiplication are.
from: cat:magmas:Magmas.Commutative op:magmas:Magmas.Commutative.ParentMethods.is_commutative op:magmas:Magmas.SubcategoryMethods.Commutative

### 010.is-associative
kind: decision
statement: ∀x,y,z (xy)z=x(yz); the full subcategory is Semigroups, owned by 011.
as-functor: the predicate whose extent is the image of 011.forget-to-magmas.
why: finite M for decision (computability); associativity need only be checked with the middle factor in a generating set of the magma (Light's test).
origin: native
compute: finite M: |M|²·|generators| comparisons
engines: GAP: IsAssociative (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd)
formal: mathlib Semigroup
needs: 010.op
test: subtraction on ℤ/3 is not associative, addition is. not: checking (xy)z=x(yz) only for x,y,z all in a generating set suffices.
from: api:011-A03 leaf:011-r03 op:magmas:Magmas.SubcategoryMethods.Associative ; survey 3.1

### 010.has-unit
kind: decision
statement: ∃e ∀x ex=x=xe; such e is unique, so it is a property of M with unique witness. Homomorphisms need not preserve it.
as-functor: the image of the faithful, non-full functor unital-magmas.forget-to-magmas; replete.
why: finite M for the search (computability).
origin: native
compute: finite M: search
engines: GAP: MultiplicativeNeutralElement (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd)
formal: mathlib IsUnital
needs: 010.op
test: (ℤ,·) has unit 1. not: (2ℤ,·) has a unit.
from: cat:magmas:Magmas.Unital op:magmas:Magmas.SubcategoryMethods.Unital

### 010.is-cancellative
kind: decision
statement: Left cancellative: every left translation y↦xy is injective; right cancellative dually; cancellative: both. Three full subcategories, closed under submagmas and products.
as-functor: replete full subcategories; op exchanges left and right.
why: finite M for decision (computability).
origin: native
compute: finite M: rows (columns) of the table have distinct entries
engines: none
formal: mathlib IsLeftCancelMul, IsRightCancelMul, IsCancelMul (classes on any Mul) ; new for the closure under submagmas and products
needs: 010.op 010.opposite
test: (ℤ_{>0},·) is cancellative. not: (ℤ,·) is.
from: ; Mathlib/Algebra/Group/Semigroup.lean

### 010.translations
kind: map
statement: L: U(M)→End_Set(U(M)), L_x(y)=xy, and R_x(y)=yx. They determine the operation: xy=L_x(y)=R_y(x).
as-functor: natural for isomorphisms (Core(Mag)); for a homomorphism f only f∘L_x=L_{f(x)}∘f.
why: none
origin: derived 010.forget-to-sets 010.op
compute: all; currying of the operation
engines: none
formal: mathlib Function.End (target monoid); new curried operation
needs: 010.op 001.hom-set
test: in (ℤ,−), L_5(3)=2 and R_5(3)=-2. not: L_x∘L_y=L_{xy} in (ℤ,−).
from: ; quasigroup theory

### 010.idempotents
kind: method
statement: E(M)={x : xx=x}; E(M)=Hom_Mag(1,M).
as-functor: a functor Mag→Set, representable by the terminal magma 1; f(E(M))⊆E(N).
why: finite M for listing (computability).
origin: native
compute: membership if equality is decidable; a list for finite M
engines: GAP: Idempotents (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd) ; Sage: idempotents (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/finite_semigroups.py) ; Sage: is_idempotent (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/examples/semigroups.py)
formal: mathlib IsIdempotentElem
needs: 010.hom-set 010.terminal
test: E((ℤ/6,·))={0,1,3,4}. not: E(M) is a submagma for M the 2×2 matrices over 𝔽₂ under multiplication.
from: op:magmas:Magmas.ElementMethods.is_idempotent op:finite_semigroups:FiniteSemigroups.ParentMethods.idempotents

### 010.center
kind: method
statement: Z(M)= elements z with xz=zx and (zx)y=z(xy), (xz)y=x(zy), (xy)z=x(yz) for all x,y; a commutative associative submagma. For semigroups the last three laws are automatic.
as-functor: a functor only on surjective homomorphisms (f(Z(M))⊆Z(N) for f surjective); hence on Core(Mag).
why: finite M for listing (computability).
origin: native
compute: finite M; for associative M test against generators
engines: GAP: Centre (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd)
formal: mathlib Set.center
needs: 010.submagma
test: the centre of 2×2 matrices over 𝔽₂ is {0,1}. not: f(Z(M))⊆Z(N) for every f (ℤ/2→S₃, 1↦(12)).
from: ; Mathlib/Algebra/Group/Center.lean

### 010.centralizer
kind: method
statement: For a subset A of an associative M, C_M(A)={x : ax=xa for all a∈A}; it depends only on the subsemigroup generated by A, and A⊆C(C(A)).
as-functor: an antitone Galois connection of P(U(M)) with itself; natural on Core(Mag).
why: associativity makes C_M(A) closed under products: in a nonassociative magma ab=ba, ac=ca does not give a(bc)=(bc)a (truth).
origin: native
compute: finite M with decidable equality: test against generators of A
engines: GAP: Centralizer (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd)
formal: mathlib Subsemigroup.centralizer
needs: 010.submagma 010.is-associative
test: C_{S₃}((123))=A₃. not: C_M(A) always contains A.
from: ; Mathlib/GroupTheory/Subsemigroup/Centralizer.lean

### 010.medial-hom-structure
kind: theorem
statement: N is medial if (ab)(cd)=(ac)(bd). For every M and medial N the pointwise product (fg)(x)=f(x)g(x) of homomorphisms M→N is a homomorphism, so Hom_Mag(M,N) is a submagma of N^U(M). Commutative semigroups are medial. For all maps M→N the pointwise product is a magma without any hypothesis.
as-functor: Hom: Mag^op×Med→Med, an internal hom on medial magmas.
why: mediality is needed: in S₃ the pointwise square of the identity, x↦x², is not a homomorphism (truth).
origin: native
compute: pointwise for all computable N
engines: none
formal: mathlib MonoidHom.mul_apply (monoids with commutative target only) ; new for medial magmas, and the pointwise product of functions from Pi.instMul
needs: 010.hom-set 010.product
test: in Hom((ℤ,+),(ℤ,+)), (×2)+(×3)=×5. not: the pointwise sum of two additive maps is additive for every additive magma.
from: cat:additive_magmas:AdditiveMagmas.Homsets cat:additive_semigroups:AdditiveSemigroups.Homsets

### 010.power-magma
kind: functor
statement: P(M): the set of subsets of U(M) with AB={ab : a∈A, b∈B}; ∅ is absorbing and A↦{a} embeds M.
as-functor: Mag→Mag by direct image; lifts the covariant powerset functor; restricts to finite subsets.
why: none
origin: native
compute: finite subsets of any computable magma
engines: GAP: ListX (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd)
formal: mathlib Set.mul, Set.singletonMulHom, Set.mul_empty, Set.empty_mul, Set.image_mul (the direct image is multiplicative) ; new for the functor on MagmaCat
needs: 010.op 001.powerset
test: in (ℤ,+), {0,1}{0,2}={0,1,2,3}. not: A↦AA is a homomorphism P(S₃)→P(S₃).
from: ; Mathlib/Algebra/Group/Pointwise/Set/Basic.lean

### 010.subquotient
kind: constructor
statement: Given a magma G, a set S and maps l: S→U(G), r: U(G)→S with rl=id, the magma S with a*b=r(l(a)l(b)). If r restricted to the submagma generated by l(S) is a homomorphism, S is the quotient of that submagma by its kernel congruence, i.e. a subquotient of G.
as-functor: on diagrams (G,l,r) and maps commuting with l and r.
why: the homomorphism condition on r is needed for S to inherit laws: with G=(ℤ,+), S={-1,0,1} and r the clamp, (1*1)*(-1)=0 but 1*(1*(-1))=1 (truth).
origin: native
compute: all computable data
engines: Sage: product (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/magmas.py) ; Sage: lift, retract (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_gap.py)
formal: new transport along a retraction
needs: 010.quotient 010.submagma
test: S={0,…,4}, G=(ℤ,+), r= residue mod 5 gives ℤ/5. not: S is associative whenever G is.
from: cat:magmas:Magmas.Subquotients op:magmas:Magmas.Subquotients.ParentMethods.product cat:semigroups:Semigroups.Subquotients

### 010.table
kind: map
statement: For a finite magma with a chosen enumeration e: {0,…,n-1}≅U(M), the function T(i,j)=e^{-1}(e(i)e(j)); changing e by σ conjugates T.
as-functor: a functor from magmas with an enumeration and enumeration-preserving isomorphisms to the discrete category of n×n tables.
why: finiteness of M is part of the type (truth); the enumeration is chosen data because the table depends on it.
origin: derived 046.enumeration 010.op
compute: n² products
engines: GAP: MultiplicationTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/grptbl.gd) ; Sage: cayley_table (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/groups.py) ; Sage: multiplication_table (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/magmas.py) ; Sage: addition_table (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_magmas.py) ; GAP Semigroups: MultiplicationTableWithCanonicalPositions (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/attr.gd)
formal: new composition of 010.op with 046.enumeration
needs: 010.op 046.enumeration
test: the table of (ℤ/2,+) in the order 0,1 is [[0,1],[1,0]]. not: isomorphic magmas have equal tables.
from: op:magmas:Magmas.ParentMethods.multiplication_table op:groups:Groups.ParentMethods.cayley_table op:additive_magmas:AdditiveMagmas.ParentMethods.addition_table

### 010.automorphism-group
kind: functor
statement: Aut(M), the group of bijective homomorphisms M→M under composition, acting on U(M).
as-functor: Core(Mag)→Grp by conjugation; not functorial for all homomorphisms.
why: finite M for computation (computability).
origin: native
compute: finite M: backtrack on a small generating set, with a stabilizer chain
engines: GAP Semigroups: AutomorphismGroup (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/isomorph.gi)
formal: mathlib MulAut.instGroup (the group of M≃*M for any Mul), MulAut.congr (conjugation by an isomorphism)
needs: 010.hom-set
test: Aut of a left-zero magma on 3 elements is S₃. not: Aut((ℤ/4,+)) has order 4.
from: api:010-A05 leaf:010-r05
