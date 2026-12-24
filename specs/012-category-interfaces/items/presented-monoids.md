# presented-monoids: Monoids with chosen generators and relations
objects: triples (X,R) with X a set and R⊆X*×X*; the monoid is ⟨X|R⟩=X*/≡_R
morphisms: monoid homomorphisms f: ⟨X|R⟩→⟨Y|S⟩ given by words f(x)∈Y* with f(u)≡_S f(v) for (u,v)∈R; two families of words are identified when they are ≡_S-equal
kind: chosen
paired-with: 012-monoids by the functor presented-monoids.realize; fully faithful and essentially surjective, so an equivalence whose inverse needs a chosen presentation of each monoid
equality: elements: ≡_R on words, semidecidable for finite (X,R), decidable with a complete rewriting system or a finite monoid; morphisms: on generators; isomorphism: undecidable
forgets-to: presented-monoids.realize generated-semigroups.forget-to-semigroups
parallel-routes: to sets through 012.forget-to-sets after presented-monoids.realize and through the generating set X: two functors presented-monoids.realize presented-monoids.generators

### presented-monoids.presentation
kind: constructor
statement: From X and R form ⟨X|R⟩ with generators map η: X→⟨X|R⟩; the coequalizer of the two maps F_Mon(R)⇉F_Mon(X).
as-functor: object part. Changing words within X* gives morphisms.
why: none
origin: native
compute: all X with decidable equality and listed or decidable R
engines: GAP: FactorFreeMonoidByRelations (https://github.com/gap-system/gap/blob/v4.14.0/lib/fpmon.gd)
formal: mathlib PresentedMonoid, PresentedMonoid.of, PresentedMonoid.lift, PresentedMonoid.mk_eq_mk_iff
needs: 012.free-monoid 012.congruence-quotient
test: ⟨a|a³=a⟩ has 3 elements. not: η is always injective.
from: cap:monoids.word-quotients

### presented-monoids.realize
kind: functor
statement: (X,R)↦⟨X|R⟩, f↦f.
as-functor: equivalence of categories onto Mon (every M is ⟨M|[m][n]=[mn],[1]=1⟩).
why: none
origin: native
compute: all
engines: none
formal: mathlib PresentedMonoid, PresentedMonoid.lift (the value on objects, and the maps out of it) ; new (the functor on presentations)
needs: presented-monoids.presentation 012.monoid
test: ⟨a,b|ab=ba⟩ realizes to (ℕ²,+). not: isomorphic realizations come from equal presentations.
from: ; Mathlib/Algebra/PresentedMonoid/Basic.lean

### presented-monoids.generators
kind: functor
statement: (X,R)↦X on the category with the same objects whose morphisms (X,R)→(Y,S) are the maps φ: X→Y with φ*(u)≡_Sφ*(v) for all (u,v)∈R; φ induces the homomorphism [w]↦[φ*(w)], and η: X→U⟨X|R⟩ is natural for these.
as-functor: functor to Set from that category, which maps to presented-monoids; on homomorphisms it is not defined.
why: the map φ is part of the data (truth): a homomorphism may send a generator to ab, and if η_Y is not injective a homomorphism sending generators to generators does not determine φ.
origin: native
compute: all
engines: GAP: GeneratorsOfMonoid (https://github.com/gap-system/gap/blob/v4.14.0/lib/monoid.gd) ; Sage: monoid_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/automatic_semigroup.py)
formal: mathlib PresentedMonoid.of, PresentedMonoid.lift ; new (the category of presentations and the naturality)
needs: presented-monoids.presentation
test: η(X) generates. not: X is an invariant of ⟨X|R⟩.
from: m:groups:relations ; relations of a presentation are R itself

### presented-monoids.lift
kind: universal
statement: Hom_Mon(⟨X|R⟩,M)≅{a: X→U(M) : a*(u)=a*(v) for all (u,v)∈R}.
as-functor: representability of the functor M↦solutions of R in M.
why: finite R and decidable equality in M for testing the condition (computability).
origin: native
compute: evaluation of both sides of each relation
engines: none
formal: mathlib PresentedMonoid.lift
needs: presented-monoids.presentation 012.free-adjunction
test: a↦[[0,1],[0,0]] gives a homomorphism from ⟨a|a²=a³⟩ to M₂(ℤ). not: each map X→M extends.
from: ; Mathlib/Algebra/PresentedMonoid/Basic.lean

### presented-monoids.word-problem
kind: decision
statement: Given u,v∈X*, is u≡_R v? Semidecidable; there is a finite (X,R) for which it is undecidable (Markov, Post 1947).
as-functor: equality of the lifts of two points to presented-monoids.realize.
why: an additional structure is required by the theorem: a complete rewriting system, finiteness, one of the classes below (computability).
origin: native
compute: finite complete systems; finite monoids by presented-monoids.enumeration; presented-monoids.trace-monoid; presented-monoids.plactic-monoid; finite length-preserving R by finite classes (presented-monoids.graded-by-length)
engines: GAP: ReducedForm (https://github.com/gap-system/gap/blob/v4.14.0/lib/rws.gd) ; GAP kbmag: ReducedWord (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg.gd)
formal: new
needs: presented-monoids.presentation
test: aab≡baa in ⟨a,b|ab=ba⟩. not: an algorithm decides it uniformly in (X,R).
from: m:groups:is_confluent

### presented-monoids.rewriting-system
kind: constructor
statement: A set of oriented rules l→r on X* inducing ≡_R; terminating when l>r for a well-founded monomial order (009.monomial-order on X*, for instance shortlex); → is the generated reduction.
as-functor: extra data over (X,R).
why: well-founded X order for shortlex to be well-founded: with X=ℤ usual order fails (truth).
origin: native
compute: finite rule sets; matching by automata
engines: GAP: KnuthBendixRewritingSystem (https://github.com/gap-system/gap/blob/v4.14.0/lib/kbsemi.gd) ; GAP: Rules, ReduceRules (https://github.com/gap-system/gap/blob/v4.14.0/lib/rws.gd) ; GAP kbmag: KBMAGRewritingSystem (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg.gd) ; Sage: RewritingSystem, rules, reduce (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py)
formal: new
needs: presented-monoids.presentation 009.monomial-order
test: {ba→ab} terminates for deglex with a<b. not: {a→aa} terminates.
from: m:groups:RewritingSystem m:groups:rewriting_system m:groups:rules m:groups:reduce m:groups:finitely_presented_group m:groups:free_group

### presented-monoids.is-confluent
kind: decision
statement: A terminating system is confluent iff all critical pairs (overlaps and inclusions of left sides) reduce to one word (Newman, Knuth–Bendix). Then normal forms are unique.
as-functor: property of rewriting systems.
why: termination: local confluence alone does not give confluence (b→a,b→c,c→b,c→d) (truth); finitely many rules for a test (computability).
origin: native
compute: finite terminating systems
engines: GAP: IsConfluent (https://github.com/gap-system/gap/blob/v4.14.0/lib/rws.gd) ; GAP kbmag: IsConfluent (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg2.gi) ; Sage: is_confluent (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py)
formal: mathlib Relation.church_rosser (a sufficient condition for confluence of an abstract relation, where one side closes in at most one step) ; new (the lemma of Newman and the test by critical pairs)
needs: presented-monoids.rewriting-system
test: {ba→ab} on two letters is confluent. not: {aa→b} is (aaa gives ab and ba).
from: m:groups:is_confluent

### presented-monoids.knuth-bendix
kind: method
statement: From a rewriting system and a total well-founded order > on X* compatible with products (a reduction order, e.g. shortlex) produce the possibly infinite reduced complete system R_> with the same congruence; R_> is unique for the given order.
as-functor: values are functions of (X,R,>); morphisms only the isomorphisms that preserve >.
why: a total order orients every equation and makes R_> unique (truth); termination requires that the reduced complete system R_> is finite; this is undecidable for given (X,R,>) (computability).
origin: native
compute: finite input; partial results after each step still give valid equalities
engines: GAP: MakeConfluent (https://github.com/gap-system/gap/blob/v4.14.0/lib/rws.gd) ; GAP kbmag: KnuthBendix (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg.gd) ; Sage: make_confluent (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py)
formal: new
needs: presented-monoids.is-confluent
test: for ⟨a|a³=a⟩ the result is {aaa→a}. not: the procedure stops for every finite presentation with solvable word problem.
from: m:groups:make_confluent m:groups:set_confluent_rewriting_system

### presented-monoids.normal-form
kind: method
statement: For a complete system the map nf: ⟨X|R⟩→X* choosing the irreducible word of each class; the image is the set of irreducible words.
as-functor: section of X*→⟨X|R⟩ in Set; not a homomorphism.
why: completeness (truth).
origin: native
compute: finite complete systems
engines: GAP: ReducedForm (https://github.com/gap-system/gap/blob/v4.14.0/lib/rws.gd) ; GAP: ReduceWordUsingRewritingSystem (https://github.com/gap-system/gap/blob/v4.14.0/lib/kbsemi.gd) ; GAP kbmag: ReducedWord (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg.gd)
formal: new
needs: presented-monoids.knuth-bendix
test: nf(baab)=aabb for {ba→ab}. not: nf(uv)=nf(u)nf(v).
from: m:groups:reduce

### presented-monoids.enumeration
kind: method
statement: For finite ⟨X|R⟩ the list of elements with right Cayley graph, by Todd–Coxeter for monoids or by the irreducible words.
as-functor: chosen enumeration (046) of the realization.
why: finiteness, undecidable from (X,R), for termination (computability).
origin: derived presented-monoids.realize generated-semigroups.enumeration
compute: finite result
engines: GAP: CosetTableOfFpSemigroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/tcsemi.gd) ; GAP: Size (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; GAP Semigroups: EnumeratorCanonical (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/main/froidure-pin.gd)
formal: new
needs: generated-semigroups.enumeration
test: ⟨a,b|a²=b²=1,aba=bab⟩ has 6 elements. not: it halts on ⟨a,b|∅⟩.
from: ; Todd–Coxeter for semigroups, Neumann 1967

### presented-monoids.irreducible-word-automaton
kind: method
statement: For X finite the irreducible words of a finite complete system form a regular language; hence a decision of finiteness of ⟨X|R⟩, its size, enumeration in shortlex order, and a rational generating series Σt^{|w|} over normal forms w. This is the growth series of the monoid for X when the order compares lengths first (shortlex), since normal forms are then shortest words.
as-functor: invariant of (X,R,>).
why: finiteness of the complete system: for infinite systems the language may be nonregular (truth); for an order not refining length the normal forms need not be geodesic.
origin: native
compute: finite complete systems
engines: GAP kbmag: ReductionAutomaton, WordAcceptor, GrowthFunction, EnumerateReducedWords (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg.gd)
formal: new
needs: presented-monoids.normal-form
test: for {ba→ab} the growth series is 1/(1-t)². not: the growth series of a monoid is rational for each finite presentation.
from: cap:monoids.trace

### presented-monoids.product-presentation
kind: comparison
statement: ⟨X|R⟩∗⟨Y|S⟩=⟨X⊔Y|R⊔S⟩; ⟨X|R⟩×⟨Y|S⟩=⟨X⊔Y|R⊔S⊔{xy=yx}⟩; pushouts add f(a)=g(a) for generators a; quotients add relations.
as-functor: presented-monoids.realize carries these operations on presentations to colimits and products in Mon.
why: none
origin: native
compute: all
engines: none
formal: mathlib Monoid.Coprod
needs: presented-monoids.realize 012.coproduct 012.limit
test: ⟨a|⟩×⟨b|⟩=⟨a,b|ab=ba⟩. not: infinite direct products are generated by the factors.
from: ; standard presentations

### presented-monoids.graded-by-length
kind: theorem
statement: If |u|=|v| for all (u,v)∈R, length descends to a homomorphism ⟨X|R⟩→(ℕ,+), each class is finite for finite X, and equality is decidable when moreover R is decidable (e.g. finite).
as-functor: ⟨X|R⟩ becomes a monoid over (ℕ,+).
why: homogeneous relations: a²=a has no length (truth); finite X for finite classes (truth); decidable R for the search (computability).
origin: native
compute: breadth-first search of the class
engines: none
formal: new
needs: presented-monoids.lift
test: the class of aba in the plactic monoid on a<b is finite. not: such a monoid is cancellative.
from: ; homogeneous presentations

### presented-monoids.trace-monoid
kind: constructor
statement: For a set X and a symmetric irreflexive relation I, M(X,I)=⟨X|xy=yx for (x,y)∈I⟩. It is cancellative; two words are equal iff their projections to each letter and each noncommuting pair of letters agree.
as-functor: functor from graphs (X,I) with maps preserving I-edges or identifying them.
why: none
origin: native
compute: all decidable I
engines: Sage: TraceMonoid (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/trace_monoid.py)
formal: new
needs: presented-monoids.presentation
test: I complete gives the free commutative monoid. not: bca=cab when I={(a,b),(b,a)}.
from: cap:monoids.trace

### presented-monoids.trace-normal-forms
kind: method
statement: The lexicographic normal form (least word in the class for an order on X) and the Foata normal form (factorization V_1⋯V_k in finite sets of pairwise commuting letters, each letter of V_{i+1} not commuting with, or equal to, some letter of V_i); the dependence poset (Hasse diagram) of the trace; alphabet and projection.
as-functor: canonical under isomorphisms of (X,I) for Foata; the lexicographic form needs an order on X.
why: none
origin: native
compute: linear in the length times |X|
engines: Sage: lex_normal_form, foata_normal_form, hasse_diagram, projection (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/trace_monoid.py)
formal: new
needs: presented-monoids.trace-monoid
test: for I={(a,c),(c,a)}: Foata of cab is (ac)(b). not: the lexicographic form is a homomorphism.
from: cap:monoids.trace

### presented-monoids.trace-growth
kind: theorem
statement: For finite X the number of traces of length n has generating series 1/D(t), D(t)=Σ_C (-1)^{|C|}t^{|C|} over the cliques C of (X,I) (Cartier–Foata).
as-functor: invariant of finite graphs under isomorphism.
why: finite X: otherwise the counts are infinite (truth).
origin: native
compute: clique enumeration
engines: Sage: dependence_polynomial, number_of_words, words (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/trace_monoid.py)
formal: new
needs: presented-monoids.trace-monoid
test: X={a,b,c}, I={(a,c)}: D=1-3t+t². not: D(t)=1-|X|t for each I.
from: cap:monoids.trace

### presented-monoids.plactic-monoid
kind: constructor
statement: For a linearly ordered X, Pl(X)=X*/(yzx=yxz for x<y≤z; xzy=zxy for x≤y<z). Elements biject with semistandard tableaux by Schensted insertion.
as-functor: functor from linear orders and strictly increasing maps.
why: linear order: the Knuth relations compare letters (truth).
origin: native
compute: normal form by row insertion, all X
engines: Sage: RSK (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/rsk.py)
formal: new
needs: presented-monoids.graded-by-length 009.linear-order
test: 213≡231 on {1,2,3}. not: 123≡321.
from: cap:monoids.hypoplactic-and-plactic-utilities

### presented-monoids.hypoplactic-monoid
kind: constructor
statement: The quotient of Pl(X) by cadb=acbd for a≤b<c≤d and bdac=dbca for a<b≤c<d; elements biject with quasi-ribbon tableaux.
as-functor: quotient of the functor Pl on linear orders.
why: none
origin: native
compute: normal form by quasi-ribbon insertion (Krob–Thibon)
engines: none
formal: new
needs: presented-monoids.plactic-monoid
test: 2413≡4231. not: 1234≡1243.
from: cap:monoids.hypoplactic-and-plactic-utilities

### presented-monoids.zero-hecke-monoid
kind: constructor
statement: For a Coxeter matrix (m_st) the monoid ⟨s | s²=s, sts⋯=tst⋯ (m_st letters, for m_st<∞)⟩; its elements biject with the Coxeter group W as sets, with product the Demazure product; the finite cases are J-trivial.
as-functor: functor from Coxeter matrices and their isomorphisms.
why: none
origin: native
compute: every Coxeter matrix with finite S: reduced words by braid moves (Tits), then ss→s
engines: Sage: HeckeMonoid (https://github.com/sagemath/sage/blob/10.9/src/sage/monoids/hecke_monoid.py)
formal: new
needs: presented-monoids.presentation
test: type A₂ gives 6 elements. not: the identity map W→H is a homomorphism.
from: cap:monoids.hecke

### presented-monoids.tietze-equivalence
kind: theorem
statement: Two finite presentations define isomorphic monoids iff they are linked by finitely many Tietze moves (add or drop a derived relation; add or drop a generator x with a relation x=w). Isomorphism of finite presentations is undecidable.
as-functor: the objects of the fibres of presented-monoids.realize are connected by these moves.
why: none
origin: native
compute: applying a given sequence of moves; no decision
engines: none
formal: new
needs: presented-monoids.realize
test: ⟨a|⟩ and ⟨a,b|b=aa⟩ are linked. not: Tietze moves preserve the number of generators.
from: ; Markov 1951
