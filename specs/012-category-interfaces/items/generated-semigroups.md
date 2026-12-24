# generated-semigroups: Semigroups with chosen generators
objects: a semigroup S with a map x: X→U(S) whose image generates S; equivalently a surjection F_Sg(X)→S. X is part of the data and may be infinite
morphisms: pairs (k: X→Y, f: S→T) with f∘x=y∘k; the wide variant with all homomorphisms f is written generated-semigroups/all and is equivalent to Semigrp (for finite X: to the finitely generated semigroups)
kind: chosen
paired-with: 010-magmas through 010.finitely-generated for finite X; generated-semigroups.forget-to-semigroups
equality: words are compared in F_Sg(X); their values in S; objects over one S are compared as maps x
forgets-to: generated-semigroups.forget-to-semigroups generated-semigroups.generators
parallel-routes: none

### generated-semigroups.generated-semigroup
kind: constructor
statement: (S,x) with every element of S a product of values x_i. Examples: matrices, transformations or residues inside a computable ambient semigroup.
as-functor: object of the category of surjections from free semigroups.
why: none
origin: native
compute: any computable ambient semigroup and enumerable X
engines: GAP: SemigroupByGenerators (https://github.com/gap-system/gap/blob/v4.14.0/lib/semigrp.gd) ; Sage: AutomaticSemigroup (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/automatic_semigroup.py) ; GAP Semigroups: GeneratorsOfSemigroup (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/rms-translat.gi)
formal: mathlib FreeSemigroup.lift (the evaluation) ; new for the structure
needs: 011.free-adjunction 011.subsemigroup
test: ((ℤ/5∖0,·),{2}) is an object. not: ((ℤ/7∖0,·),{2}) is.
from: cat:finitely_generated_semigroups:FinitelyGeneratedSemigroups op:finitely_generated_semigroups:FinitelyGeneratedSemigroups.ParentMethods.semigroup_generators op:semigroups:Semigroups.ParentMethods.semigroup_generators op:semigroups:Semigroups.ParentMethods.magma_generators cap:monoids.automatic-semigroup-closure

### generated-semigroups.forget-to-semigroups
kind: functor
statement: (S,x)↦S, (k,f)↦f.
as-functor: faithful on the full subcategory of objects with x injective; every S lies in the image via X=U(S), a canonical section, and via a finite X exactly for finitely generated S.
why: none
origin: native
compute: all
engines: none
formal: new
needs: generated-semigroups.generated-semigroup
test: two generating families of one S give objects with the same image. not: the functor is full with the strict morphisms.
from: ; existence versus chosen data

### generated-semigroups.generators
kind: functor
statement: (S,x)↦X.
as-functor: functor to Set; (k,f)↦k.
why: none
origin: native
compute: all
engines: GAP: GeneratorsOfSemigroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/semigrp.gd) ; Sage: semigroup_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/automatic_semigroup.py) ; Sage: ngens (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: new projection
needs: generated-semigroups.generated-semigroup
test: a quotient S→T gives (T,q∘x) with the same X. not: X is an invariant of S.
from: op:semigroups:Semigroups.Quotients.ParentMethods.semigroup_generators

### generated-semigroups.word-value
kind: map
statement: The surjection ev: F_Sg(X)→S, w↦ product of generators; two words are equal in S iff their values agree.
as-functor: natural in (S,x); it is the counit restricted along x.
why: none
origin: derived generated-semigroups.forget-to-semigroups 011.free-adjunction
compute: all; equality of words is decidable when S has decidable equality
engines: GAP Semigroups: EvaluateWord (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/main/orbits.gd)
formal: mathlib FreeSemigroup.lift
needs: 011.free-adjunction
test: with x=2 in ℤ/7, x³=1 has the value 1. not: ev is injective for finite S.
from: ; Froidure and Pin 1997

### generated-semigroups.factorization
kind: method
statement: For y∈S the shortlex-least word w with ev(w)=y: a section of ev.
as-functor: a map of sets U(S)→F_Sg(X); it needs a well-order on X and is functorial only for order-preserving generator maps that are isomorphisms.
why: a well-order on X for the least word (truth); S finite or a finite search bound for termination on non-members (computability).
origin: native
compute: breadth-first search on the Cayley graph; Froidure–Pin gives all elements in |S|·|X| steps
engines: GAP: Factorization (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: reduced_word (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/braid.py) ; GAP Semigroups: MinimalFactorization, Factorization (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/factor.gd)
formal: mathlib List.Shortlex, List.Shortlex.wf (the order) ; new for the section of ev
needs: generated-semigroups.word-value 009.linear-order
test: in (ℤ/5∖0,·) with x=2 the element 3 has word xxx. not: the shortlex word of a product is the product of the shortlex words.
from: cap:monoids.automatic-semigroup-closure

### generated-semigroups.cayley-graph
kind: functor
statement: The right Cayley graph: vertices U(S), edges y→y·x_i labelled i; left and two-sided versions with x_i·y.
as-functor: functor to X-labelled directed graphs; a relabelling k maps edges.
why: finite S and X for the full graph (computability); neighbours of a vertex need only finite X.
origin: native
compute: neighbours in one product; full graph for finite S
engines: Sage: cayley_graph (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/semigroups.py) ; Sage: succ_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/finitely_generated_semigroups.py) ; GAP Semigroups: RightCayleyDigraph, LeftCayleyDigraph (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/main/froidure-pin.gd)
formal: mathlib SimpleGraph.mulCayley (undirected, without labels) ; lean-categories LeanCategories.Topology.PresentedCayleyEdge (labelled, presented groups) ; new for the labelled quiver of a generated semigroup
needs: generated-semigroups.generated-semigroup
test: the right Cayley graph of ℤ/3 with generator 1 is a directed 3-cycle. not: the strongly connected components of the right graph are the L-classes.
from: op:semigroups:Semigroups.ParentMethods.cayley_graph op:finitely_generated_semigroups:FinitelyGeneratedSemigroups.ParentMethods.succ_generators op:finite_groups:FiniteGroups.ParentMethods.cayley_graph_disabled

### generated-semigroups.enumeration
kind: method
statement: For X with an enumeration (finite or infinite) the shortlex enumeration of S, giving an object of 046 over U(S).
as-functor: functor from generated semigroups with enumerated X and order-preserving generator maps to enumerated sets with surjections.
why: decidable equality in S to remove repetitions (computability); countable X since the image of a countable set is countable (truth).
origin: derived generated-semigroups.word-value 046.finite-support-traversal
compute: all such S, lazily; |S| is returned if the process ends
engines: GAP: Enumerator (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd)
formal: new
needs: generated-semigroups.word-value 046.enumeration
test: for X={2,3} in (ℤ_{>0},·) the first products by word length are 2,3,4,6,9. not: the process ends iff X is finite.
from: ; survey 3.2

### generated-semigroups.is-finite
kind: decision
statement: Decide whether the semigroup generated by finitely many given elements is finite.
as-functor: a predicate on objects invariant under isomorphism.
why: a class of ambient semigroups must be named: decidable for matrices over a field of characteristic 0 (Jacob; Mandel and Simon), undecidable for finite presentations (computability).
origin: native
compute: matrix semigroups over number fields; finite rings trivially
engines: GAP: IsFinite (https://github.com/gap-system/gap/blob/v4.14.0/lib/clas.gd) ; GAP Semigroups: IsFinite (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/properties.gd)
formal: new
needs: generated-semigroups.generated-semigroup
test: ⟨[[1,1],[0,1]]⟩ over ℤ is infinite. not: ⟨[[0,1],[1,0]]⟩ is infinite.
from: ; Mandel and Simon 1977

### generated-semigroups.minimal-generators
kind: method
statement: For J-trivial or more generally finite S: the irreducible elements S∖S² lie in every generating set; a generating set of least cardinality (rank) exists and is not unique.
as-functor: S↦S∖S² is functorial for isomorphisms.
why: finiteness for existence of an irredundant generating set: (ℚ,+) has no minimal generating set (truth).
origin: native
compute: finite S: J-class by J-class search
engines: GAP Semigroups: MinimalSemigroupGeneratingSet, SmallSemigroupGeneratingSet, IrredundantGeneratingSubset (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/attr.gd)
formal: new
needs: generated-semigroups.generated-semigroup 011.green-relations
test: the full transformation monoid T_n for n≥3 has rank 3. not: every generating set of ℤ/6 with two elements has least cardinality.
from: ; GAP Semigroups
