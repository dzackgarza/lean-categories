# 073-quotients-sets: Quotients of sets
objects: a surjection q:X→Q.
morphisms: squares (f:X→Y, g:Q→P) with r∘f=g∘q; g is determined by f.
kind: existence (surjectivity; a section is not part of the object, see 073.section)
paired-with: retracts-sets (a chosen section), by retracts-sets.to-quotient
equality: two quotients q,q' of one X are equal as quotients iff ker q=ker q', equivalently isomorphic under X (073.quotient-lattice); as objects of the total category isomorphic iff related by bijections of X and Q.
forgets-to: 073.domain, 073.codomain, 073.inclusion-to-arrows
parallel-routes: 073→041→Sets by domain or codomain and the direct functors: `cell 073.arrow-comparisons`

### 073.from-surjection
kind: constructor
statement: q:X→Q with every point of Q a value. Then Q≅X/ker q under X.
as-functor: the full subcategory of 041 on epimorphisms of Sets.
why: surjective: [1]→[2] is not a quotient (truth).
origin: native
compute: surjectivity decidable for finite X and Q with equality test on Q.
engines: GAP: IsSurjective (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd) ; CAP: IsEpimorphism (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib CategoryTheory.Epi, Function.Surjective
needs: 041.arrow 001.is-surjective
test: ℤ→ℤ/5. not: n↦2n:ℤ→ℤ is a quotient of ℤ.
from: api:073-A01 leaf:073-r01 con:Quotients ; Mathlib.CategoryTheory.Types.Basic

### 073.from-relation
kind: constructor
statement: For an equivalence relation E on X the projection q_E:X→X/E, x↦[x]; [x]=[y] iff xEy.
as-functor: from setoids (X,E) with relation-preserving maps to 073; an equivalence (073.relation-comparison).
why: none
origin: native
compute: X/E as classes with equality decided by E; canonical representatives only with extra structure (046.quotient-traversal).
engines: GAP: EquivalenceRelationByPartition (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd) ; Sage: DisjointSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_set.pyx)
formal: mathlib Setoid, CategoryTheory.regularEpiOfKernelPair
needs: 001.quotient 073.from-surjection
test: a~b iff a−b even on ℤ: two classes. not: the relation |a−b|≤1 on ℤ defines a quotient with [a]=[b] iff |a−b|≤1.
from: api:073-A02 leaf:073-r02 ; Mathlib.Data.Setoid.Basic

### 073.domain
kind: functor
statement: (q:X→Q)↦X, (f,g)↦f; faithful.
as-functor: 073→Sets.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Arrow.leftFunc
needs: 073.from-surjection
test: domain(ℤ→ℤ/5)=ℤ. not: it is full.
from: api:073-A01 leaf:073-r01 ; Mathlib.CategoryTheory.Comma.Arrow

### 073.codomain
kind: functor
statement: (q:X→Q)↦Q, (f,g)↦g; not faithful.
as-functor: 073→Sets.
why: none
origin: native
compute: identity.
engines: none
formal: new, restriction of mathlib CategoryTheory.Arrow.rightFunc
needs: 073.from-surjection
test: codomain(ℤ→ℤ/5)=ℤ/5. not: it is faithful: id and n↦n+5 induce the same g.
from: api:073-A01 leaf:073-r01 ; Mathlib.CategoryTheory.Comma.Arrow

### 073.inclusion-to-arrows
kind: functor
statement: The full inclusion in 041; right adjoint (coreflector) f↦(X→im f).
as-functor: Hom(q,f)=Hom(q,X→im f) for q surjective.
why: none
origin: native
compute: identity; coreflector by 001.image.
engines: none
formal: mathlib CategoryTheory.Arrow, CategoryTheory.Limits.Types.monoFactorisation
needs: 073.from-surjection 041.arrow 001.image
test: the coreflection of n↦n²:[3]→ℕ is [3]→{0,1,4}. not: the inclusion has a left adjoint sending f to (cod f→cod f).
from: api:073-A01 leaf:073-r01 api:073-A03 leaf:073-r03 ; Mathlib.CategoryTheory.Limits.Types.Images

### 073.arrow-comparisons
kind: cell
statement: 041.domain∘incl=073.domain, 041.codomain∘incl=073.codomain.
as-functor: identity components.
why: none
origin: derived 073.inclusion-to-arrows 041.domain 041.codomain 073.domain 073.codomain
compute: identity.
engines: none
formal: new (definitional)
needs: 073.inclusion-to-arrows 041.domain 041.codomain 073.domain 073.codomain
test: at ℤ→ℤ/5 the codomain route gives ℤ/5. not: domain≅codomain.
from: api:073-A01 leaf:073-r01 ; Mathlib.CategoryTheory.Comma.Arrow

### 073.descend
kind: method
statement: f:X→Y induces g:Q→P with r∘f=g∘q iff q(x)=q(x')⇒r(f(x))=r(f(x')); g(q(x))=r(f(x)) is unique. Special case P=Y: maps Q→Y are maps X→Y constant on the classes.
as-functor: the hom-set of 073: Hom(q,r)={f : E⊆(f×f)^{-1}E'}.
why: constancy on classes: n↦⌊n/2⌋ on ℤ does not descend to ℤ/2 (truth).
origin: native
compute: g is computed by applying r∘f to any representative, so representatives must be available; condition decidable for finite X, or on listed generators of E.
engines: CAP: UniversalMorphismFromCoequalizer (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Quotient.map', Function.FactorsThrough
needs: 073.from-surjection 001.quotient-map
test: n↦n² descends to a map ℤ/4→ℤ/8. not: n↦n² descends to ℤ/3→ℤ/9.
from: api:073-A01 leaf:073-r01 api:073-A03 leaf:073-r03 ; Mathlib.Data.Quot

### 073.kernel-pair
kind: universal
statement: For any f:X→Y, ker f=X×_YX={(x,x') : f(x)=f(x')} is an equivalence relation with projections p_1,p_2; a surjection q is the coequalizer of its kernel pair, and an equivalence relation E is the kernel pair of q_E.
as-functor: functor from 041 to equivalence relations with maps f×f.
why: none
origin: native
compute: decidable iff equality of values of f is; listed by pairs.
engines: GAP: EquivalenceRelationByRelation from a supplied relation (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib Setoid.ker, CategoryTheory.IsKernelPair
needs: 001.pullback 001.coequalizer 073.from-surjection
test: ker(n↦|n|) on {−1,0,1} has 5 pairs. not: every reflexive symmetric relation is a kernel pair.
from: api:073-A02 leaf:073-r02 ; Mathlib.CategoryTheory.Limits.Shapes.KernelPair

### 073.relation-comparison
kind: comparison
statement: q↦(X,ker q) and (X,E)↦q_E are inverse equivalences between 073 and the category of sets with an equivalence relation; over fixed X an isomorphism of ordered sets between quotients of X and equivalence relations on X.
as-functor: equivalence of categories over Sets (domain).
why: none
origin: native
compute: total.
engines: none
formal: mathlib Setoid.ker, Setoid.classes
needs: 073.from-relation 073.kernel-pair
test: the 5 equivalence relations on [3] give 5 quotients. not: quotients of X correspond to subsets of X.
from: api:073-A02 leaf:073-r02 ; Mathlib.Data.Setoid.Basic

### 073.generated-equivalence
kind: constructor
statement: For R⊆X×X the least equivalence relation ⟨R⟩ containing R: x⟨R⟩y iff there is a finite sequence x=x_0,…,x_n=y with (x_i,x_{i+1})∈R∪R^{-1}. ⟨R⟩=ker of X→coeq(R⇉X).
as-functor: left adjoint of the inclusion of equivalence relations on X into P(X×X); functorial for maps f with (f×f)R⊆R'.
why: finite sequences suffice for infinite R (truth); decidability can fail for finite presentations over infinite X, e.g. the word problem (computability).
origin: native
compute: finite X: union-find, O(|R|α(|X|)); listed R: 001.coequalizer listing, equality semi-decidable.
engines: Sage: union (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_set.pyx) ; GAP: EquivalenceRelationByPairs JoinEquivalenceRelations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib Relation.EqvGen, Setoid.eqvGen_eq
needs: 001.quotient
test: R={(0,1),(2,1)} on [4]: classes {0,1,2},{3}. not: ⟨R⟩=R∪R^{-1}.
from: api:073-A02 leaf:073-r02 cap:sets.disjoint-set-union-find m:sets:union m:sets:DisjointSet m:sets:DisjointSet_class ; Mathlib.Data.Setoid.Basic

### 073.class
kind: method
statement: [x]={y : yEx}=q^{-1}(q(x)), the saturated subset of x; classes are nonempty, pairwise disjoint and cover X.
as-functor: X→P(X) constant on classes; injective X/E→P(X).
why: none
origin: native
compute: decidable membership if E is; finite list for finite X.
engines: GAP: EquivalenceClassOfElement Successors (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd) ; Sage: root_to_elements_dict (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_set.pyx)
formal: mathlib Setoid.classes, Setoid.IsPartition
needs: 073.from-relation 001.fibre
test: [7] mod 5 = {…,−3,2,7,12,…}. not: every class has the same cardinality.
from: api:073-A02 leaf:073-r02 m:sets:root_to_elements_dict ; Mathlib.Data.Setoid.Partition

### 073.equivalent
kind: decision
statement: For x,y∈X the proposition q(x)=q(y), i.e. xEy.
as-functor: pullback of the equality predicate of Q along q×q.
why: decidable equality on Q: for groups given by finite presentations it is undecidable (computability).
origin: native
compute: compare images, or canonical representatives, or run union-find find on both.
engines: Sage: find (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_set.pyx)
formal: mathlib Quot, Relation.EqvGen
needs: 073.from-relation 001.equal-elements
test: 7~−3 mod 5. not: 7~4 mod 5.
from: api:073-A02 leaf:073-r02 m:sets:find ; Mathlib.Data.Quot

### 073.section
kind: method
statement: A section s:Q→X with q∘s=id, a system of representatives; the set of sections is ∏_{t∈Q}q^{-1}(t), nonempty by choice. With an enumeration of X: s(t)=element of q^{-1}(t) of least rank.
as-functor: not functorial: no s natural for all morphisms of 073 exists (the swap of [2] over 1).
why: existence for infinite Q is the axiom of choice (choice); for enumerated X none (046.find-first).
origin: derived 001.section 060.sections
compute: enumerated X and decidable E.
engines: Sage: element_to_root_dict (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_set.pyx)
formal: mathlib Quotient.out, Function.surjInv
needs: 073.from-surjection 060.sections 046.find-first
test: ℤ→ℤ/5 has the section with values 0,…,4. not: q has a unique section.
from: api:073-A02 leaf:073-r02 m:sets:element_to_root_dict ; Mathlib.Data.Quot

### 073.quotient-lattice
kind: constructor
statement: The set Quot(X) of equivalence relations on X ordered by E≤E' iff E⊆E' (X/E→X/E' exists, E refines E'). It is a complete lattice: meet ⋂E_i, join ⟨⋃E_i⟩; least element equality, greatest X×X. The quotient by the meet is im(X→∏X/E_i), by the join the pushout of the X/E_i under X.
as-functor: Sets^op→complete lattices by pullback of relations along f (preserves meets); covariantly by generated relations (preserves joins).
why: none
origin: native
compute: finite X: meet by pairs of labels, join by union-find.
engines: GAP: MeetEquivalenceRelations JoinEquivalenceRelations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd) ; Sage: inf sup refinements coarsenings (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/set_partition.py)
formal: mathlib Setoid.completeLattice, Setoid.sup_eq_eqvGen, Setoid.sSup_eq_eqvGen ; new for the quotients as image in the product and as pushout
needs: 073.relation-comparison 073.generated-equivalence 001.pushout
test: on ℤ: (mod 4)∧(mod 6)=(mod 12), (mod 4)∨(mod 6)=(mod 2). not: the lattice is distributive for |X|=3.
from: api:073-A01 leaf:073-r01 ; Mathlib.Data.Setoid.Basic

### 073.number-of-classes
kind: method
statement: |X/E|, the index of E; for finite X with all classes of size k, |X|=k|X/E|.
as-functor: 073.codomain on Core followed by 002.cardinality.
why: not computable from a decidable E on ℕ (computability): whether one class or two.
origin: derived 073.codomain 002.cardinality
compute: finite X: number of roots; X=ℤ with E=mod n: n.
engines: Sage: number_of_subsets (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_set.pyx) ; GAP: EquivalenceClasses (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib Setoid.classes, Finset.sum_card_fiberwise_eq_card_filter
needs: 073.codomain 002.cardinality
test: the relation of 073.generated-equivalence with R={(0,1),(2,1)} on [4] has 2 classes. not: 3.
from: m:sets:number_of_subsets ; Sage disjoint_set

### 073.partitions
kind: comparison
statement: Equivalence relations on X correspond to partitions of X (sets of nonempty pairwise disjoint subsets with union X): E↦X/E⊆P(X), 𝒜↦"in the same block".
as-functor: isomorphism of ordered sets; the set of partitions with finitely many blocks numbered 0..k−1 is the set of surjections X→[k], a torsor under Perm([k]) over the partitions with k blocks.
why: k finite only for the numbered version (truth: numbering of infinitely many blocks needs an enumeration).
origin: native
compute: finite X: enumerated by 046.set-partitions-traversal, S(n,k) with k blocks.
engines: Sage: SetPartition SetPartitions (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/set_partition.py) ; GAP: PartitionsSet NrPartitionsSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; SymPy: Partition RGS (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/combinatorics/partitions.py)
formal: mathlib Setoid.Partition.orderIso, Setoid.IsPartition
needs: 073.relation-comparison 073.class
test: 7 partitions of a 4-set into 2 blocks. not: 14 (that is the number of surjections [4]→[2]).
from: api:073-A02 leaf:073-r02 m:sets:make_set ; Mathlib.Data.Setoid.Partition

### 073.saturate
kind: method
statement: For A⊆X the saturation q^{-1}q(A)=⋃_{a∈A}[a], the least union of classes containing A; saturated subsets of X correspond to subsets of Q.
as-functor: closure operator on P(X), image of P(Q) under q^{-1}.
why: none
origin: derived 006.preimage 006.direct-image
compute: finite X, or finite listed classes.
engines: none
formal: mathlib Setoid.classes
needs: 006.preimage 006.direct-image 073.class
test: mod 5, saturation of {0,1}: 5ℤ∪(5ℤ+1). not: the complement of a saturated set is not saturated.
from: api:073-A02 leaf:073-r02 ; Mathlib.Data.Setoid.Basic

### 073.restrict-and-product
kind: method
statement: For A⊆X: A/(E∩A²)→X/E is injective, with image q(A). For quotients of X and Y: (X×Y)/(E×E')≅X/E×Y/E' and (X⊔Y)/(E⊔E')≅X/E⊔Y/E'.
as-functor: 073 has finite products and all colimits, computed on domain and codomain; infinite products by choice.
why: infinite products of surjections being surjective is equivalent to choice (choice).
origin: derived 041.limits-and-colimits
compute: total with decidable relations.
engines: none
formal: mathlib Setoid.prodQuotientEquiv, Setoid.comapQuotientEquiv (A/(E∩A²) is the image), Setoid.piQuotientEquiv ; new for the disjoint union
needs: 073.from-relation 041.limits-and-colimits
test: (ℤ×ℤ)/(mod 2,mod 3) has 6 classes. not: the equalizer in 041 of two maps of quotients is a quotient (it need not be surjective).
from: api:073-A03 leaf:073-r03 ; Mathlib.Data.Setoid.Basic

### 073.image-comparison
kind: comparison
statement: For f:X→Y, X/ker f→im f, [x]↦f(x), is a bijection, and f is the composite X→X/ker f≅im f→Y.
as-functor: natural in f∈041.
why: none
origin: derived 001.coimage-image 073.kernel-pair
compute: [x]↦f(x) total; inverse by search for a preimage.
engines: none
formal: mathlib Setoid.quotientKerEquivRange
needs: 001.coimage-image 073.kernel-pair
test: ℤ→ℤ, n↦n²: classes {±n} ↔ squares. not: X/ker f≅Y for every f.
from: api:073-A03 leaf:073-r03 ; Mathlib.Data.Setoid.Basic
