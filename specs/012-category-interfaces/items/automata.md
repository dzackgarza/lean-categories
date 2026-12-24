# automata: Finite automata, transducers and weighted automata
objects: Weighted automata over a semiring S: finite state set Q, alphabet A, initial and final vectors, matrices μ(a) ∈ S^{Q×Q}. S = Boolean gives automata; output monoid gives transducers.
morphisms: State maps preserving transitions, initial and final data (forward and backward morphisms); equivalence = same behaviour.
kind: chosen
paired-with: recognizable languages and series
equality: Equality of behaviour: decidable for Boolean S and for fields; undecidable for the tropical semiring in general.
forgets-to: automata.behaviour
parallel-routes: none

### automata.finite-state-machine
kind: constructor
statement: From transition lists, functions, or adjacency matrices; states, transitions, initial, final, input and output alphabets, ε-transitions; complete, deterministic, connected; graph and components; accessible and coaccessible parts.
as-functor: Automaton ↦ labelled digraph.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.finite_state_machine {FiniteStateMachine, Automaton, Transducer, FSMState, FSMTransition} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/finite_state_machine.html), sage.combinat.finite_state_machine FiniteStateMachine.{is_deterministic, is_complete, accessible_components, coaccessible_components, completion, adjacency_matrix}
formal: mathlib DFA, NFA, εNFA (acceptors; DFA is complete by definition) ; new for output alphabets, components and accessible or coaccessible parts
needs: words.word digraphs.digraph
test: trimming keeps the language; not: every automaton is deterministic.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.finite_state_machine *

### automata.behaviour
kind: functor
statement: Language or series: w ↦ λμ(w)γ ∈ S; run on an input word with outputs; final outputs; language enumeration by length, counts by powers of the adjacency matrix.
as-functor: Functor from automata with forward morphisms to series (constant on connected components).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.finite_state_machine FiniteStateMachine.{process, iter_process, language, number_of_words} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/finite_state_machine.html), sage.combinat.finite_state_machine Automaton.{process, language}
formal: mathlib DFA.accepts, NFA.accepts, εNFA.accepts (languages) ; new for weighted series, outputs, and enumeration by length
needs: automata.finite-state-machine
test: words without 11: Fibonacci counts; not: a^nb^n is recognizable.
from: cap:combinatorics.enumeration-and-structures

### automata.closure-operations
kind: constructor
statement: Union, intersection (product), complement, concatenation, Kleene star, reversal, transposition, projections, composition of transducers, ε-removal; decide emptiness, inclusion, equivalence.
as-functor: Regular languages form a Boolean algebra closed under inverse and direct images of monoid morphisms.
why: finite state sets and finite alphabets: products and subset automata stay finite
origin: native
compute: finite constructions; complement by determinization
engines: Sage: sage.combinat.finite_state_machine FiniteStateMachine.{intersection, composition, concatenation, kleene_star, transposition, disjoint_union, product_FiniteStateMachine, projection} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/finite_state_machine.html), sage.combinat.finite_state_machine Automaton.{complement, is_equivalent}
formal: mathlib Language.IsRegular.add, Language.IsRegular.inf, Language.IsRegular.compl, Language.IsRegular.reverse, DFA.union, DFA.inter, NFA.reverse, εNFA.toNFA_correct (ε-removal) ; new for concatenation, star, projections, composition of transducers and the decisions
needs: automata.behaviour
test: L ∩ L^c = ∅; not: regular languages are closed under infinite union.
from: cap:combinatorics.enumeration-and-structures

### automata.determinize-minimize
kind: constructor
statement: Subset construction; Moore partition refinement, Brzozowski; minimal complete deterministic automaton = Myhill-Nerode quotient; for fields, minimal linear representation (Schützenberger).
as-functor: Reflection onto minimal objects among accessible deterministic automata.
why: finite index: for termination
origin: native
compute: exponential for subsets
engines: Sage: sage.combinat.finite_state_machine Automaton.{determinisation, minimization} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/finite_state_machine.html), sage.combinat.finite_state_machine FiniteStateMachine.{quotient, equivalence_classes, prepone_output, merged_transitions}, sage.combinat.recognizable_series RecognizableSeries.minimized (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/recognizable_series.html)
formal: mathlib NFA.toDFA, NFA.toDFA_correct (subset construction), Language.toDFA, Language.accepts_toDFA, Language.isRegular_iff_finite_range_leftQuotient (Myhill–Nerode automaton) ; new for minimality, partition refinement, Brzozowski's method and minimal linear representations
needs: automata.closure-operations
test: a^* b over {a,b} has 3 states when complete; not: minimal NFA are unique.
from: cap:combinatorics.enumeration-and-structures

### automata.recognizable-series
kind: constructor
statement: Rational series over S: module under sum and scalars, Hadamard product (commutative S), transposed; rank of the Hankel matrix; zero test over fields.
as-functor: Functor in S for semiring maps.
why: field: minimization by linear algebra
origin: native
compute: linear algebra
engines: Sage: sage.combinat.recognizable_series {RecognizableSeries, RecognizableSeriesSpace, PrefixClosedSet} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/recognizable_series.html), sage.combinat.recognizable_series RecognizableSeries.{hadamard_product, is_trivial_zero, linear_representation, transposed}
formal: new
needs: automata.behaviour 012.free-monoid
test: length series is rational with 2 states; not: |w|_a^{|w|} is rational.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.recognizable_series *

### automata.regular-sequences
kind: constructor
statement: k-regular sequences: f(n) = λμ(n_0)…μ(n_r)γ in base k digits; from recurrences, guessed from values; shifts, subsequence f(an+b), partial sums, differences, pointwise product, boundedness test (Mandel-Simon).
as-functor: Module over R stable under decimation; k-automatic = finite range.
why: boundedness decided over Z or Q via non-negative tensor square
origin: native
compute: linear representations
engines: Sage: sage.combinat.regular_sequence {RegularSequence, RegularSequenceRing, RecurrenceParser} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/regular_sequence.html), sage.combinat.regular_sequence RegularSequence.{subsequence, partial_sums, is_bounded, shift_left}, sage.combinat.regular_sequence RegularSequenceRing.{from_recurrence, guess}, sage.combinat.regular_sequence_bounded regular_sequence_is_bounded (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/regular_sequence_bounded.html)
formal: new
needs: automata.recognizable-series
test: binary sum of digits is 2-regular; not: 2^n is 2-regular.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.regular_sequence * combinat.regular_sequence_bounded * combinat.regular_sequence_test *

### automata.transducer-constructions
kind: constructor
statement: Generators: digit recursions, Gray code, counting subblocks, pointwise operators, identity, wait, all or any; automata for one word, containing a word.
as-functor: Letter-to-letter transducers form a category under composition.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.finite_state_machine_generators {AutomatonGenerators, TransducerGenerators} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/finite_state_machine_generators.html), sage.combinat.finite_state_machine_generators TransducerGenerators.{Recursion, GrayCode, CountSubblockOccurrences, operator}
formal: new
needs: automata.closure-operations
test: Gray code by a 3-state transducer; not: squaring in binary is a finite transduction.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.finite_state_machine_generators *

### automata.moments
kind: method
statement: Asymptotic mean, variance, covariance of output sums over random inputs of length n for a complete deterministic aperiodic transducer; moments waiting time; Parry (maximal entropy) measure.
as-functor: Invariant of minimal machine.
why: aperiodic and connected for unique constants; finite Q
origin: native
compute: derivatives of the characteristic polynomial
engines: Sage: sage.combinat.finite_state_machine FiniteStateMachine.{asymptotic_moments, moments_waiting_time, is_Markov_chain, markov_chain_simplification, number_of_words} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/finite_state_machine.html), sage.combinat.finite_state_machine Automaton.shannon_parry_markov_chain
formal: new
needs: automata.behaviour probability.random-variable
test: sum of binary digits: mean n/2; not: variance is always non-zero.
from: cap:combinatorics.enumeration-and-structures

### automata.regular-expressions
kind: theorem
statement: Expressions over A from ∅, ε, letters by +, · and *; the language of an expression. Kleene: for A finite a language is recognized by a finite automaton iff it is denoted by an expression. Over a semiring S (Schützenberger): a series is recognizable iff it is rational, i.e. in the least class with polynomials closed under scalars, sum, product and star of proper series.
as-functor: Homomorphism from the term algebra to the star-semiring of languages, natural for monoid maps A^* → B^* given by letters ↦ words.
why: A finite: A^1 for A infinite is the behaviour of a two-state automaton and not of an expression; proper series: Σs^n is not defined for constant term s without completeness of S
origin: native
compute: Expression to automaton by position or derivative construction; automaton to expression by state elimination, exponential size.
engines: GAP Automata: RatExpToAut, FAtoRatExp, RationalExpression (https://github.com/gap-packages/automata)
formal: mathlib RegularExpression, RegularExpression.matches' (the language), RegularExpression.rmatch (matching by derivatives) ; new for Kleene's theorem and rational series
needs: automata.closure-operations automata.recognizable-series
test: (a+b)^*b denotes the words ending in b, two states. not: every regular language has a star-free expression with complement ((aa)^*).
from: none ; Mathlib/Computability/RegularExpressions.lean
