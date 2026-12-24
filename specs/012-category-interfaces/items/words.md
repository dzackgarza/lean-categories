# words: Words and word morphisms
objects: For a set A (alphabet, any size): finite words A*, right-infinite A^N and bi-infinite A^Z; order-dependent notions use a chosen total order of A.
morphisms: Word morphisms A* → B* (monoid homomorphisms); extended to infinite words when no letter in the relevant word is erased for ever.
kind: existence
paired-with: an ordering of A
equality: Finite words: letterwise. Infinite words: undecidable for computable sequences in general; decidable for purely morphic or automatic ones by the stated procedures.
forgets-to: words.word
parallel-routes: none

### words.word
kind: constructor
statement: From list, string, function N → A, iterator, prefix and length; concatenation, power, length, letter counts (Parikh vector), prefix, suffix, factor; free monoid structure and left action on infinite words.
as-functor: A ↦ A*, functor to monoids; left adjoint; A ↦ A^N functor to sets.
why: none
origin: native
compute: finite; lazily for infinite
engines: Sage: sage.combinat.words.words {Words, FiniteWords, InfiniteWords} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/words.html), sage.combinat.words.word Word (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/word.html), sage.combinat.words.finite_word FiniteWord_class.{concatenate, abelian_vector, evaluation_dict} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/finite_word.html), sage.combinat.words.abstract_word Word_class.length (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/abstract_word.html); GAP: FreeMonoid (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/monoid.gd)
formal: mathlib FreeMonoid, FreeMonoid.of, FreeMonoid.lift, FreeMonoid.countP (finite words and letter counts) ; new (infinite and bi-infinite words with the left action of finite words)
needs: 012.free-monoid
test: |A*_n| = |A|^n; not: A* is commutative for |A| = 2.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.words.word * combinat.words.words * combinat.words.word_datatypes * combinat.words.word_infinite_datatypes * combinat.words.word_char * combinat.words.abstract_word * combinat.words.alphabet * combinat.words.infinite_word * combinat.words.word_options *

### words.factors-and-complexity
kind: method
statement: Factor sets, occurrence, factor complexity p(n), abelian, palindromic complexity; left, right, bispecial factors; return words; Rauzy graphs; suffix trie and tree; balance; critical exponent, topological entropy.
as-functor: Factor language: functor from words under factor inclusion to factor-closed languages.
why: none
origin: native
compute: suffix tree for finite words
engines: Sage: sage.combinat.words.finite_word FiniteWord_class.{factor_set, number_of_factors, factor_complexity, abelian_complexity, left_special_factors, bispecial_factors, return_words, rauzy_graph, suffix_tree, is_balanced, critical_exponent, topological_entropy} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/finite_word.html), sage.combinat.words.suffix_trees {SuffixTrie, ImplicitSuffixTree} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/suffix_trees.html)
formal: new (for bi-infinite words the patterns on a finite shape are in Mathlib as SymbolicDynamics.FullShift.LanguageOn, and entropy as Dynamics.coverEntropy)
needs: words.word
test: Fibonacci word has p(n) = n+1; not: bounded complexity implies a periodic word from the start.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.words.suffix_trees * combinat.words.finite_word *

### words.periodicity-and-powers
kind: decision
statement: Periods, borders, primitive root, exponent, squares, cubes, overlap, conjugacy (cyclic shift), quasiperiods; Fine-Wilf; search by border table (KMP, Boyer-Moore tables).
as-functor: Invariant under injective letter maps.
why: none
origin: native
compute: linear time
engines: Sage: sage.combinat.words.finite_word FiniteWord_class.{border, periods, has_period, is_primitive, primitive, exponent, is_square_free, is_cube_free, is_overlap, is_conjugate_with, conjugates, quasiperiods, good_suffix_table, squares} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/finite_word.html)
formal: mathlib List.HasPeriod, List.HasPeriod.gcd (the theorem of Fine and Wilf), List.IsRotated (conjugacy) ; new (borders, primitive roots, exponents, powers and search)
needs: words.word
test: a word of length 6 with periods 3 and 4 has period 1; not: abab is primitive.
from: cap:combinatorics.enumeration-and-structures

### words.palindromes
kind: method
statement: Palindromic factors, maximal lengths at each centre, defect |w|+1-|Pal(w)| ≥ 0, f-palindromes for an involution f, iterated palindromic closure (left, right), lacunas.
as-functor: Natural for injective letter maps commuting with f.
why: none
origin: native
compute: linear time
engines: Sage: sage.combinat.words.finite_word FiniteWord_class.{palindromes, lengths_maximal_palindromes, defect, is_palindrome, iterated_left_palindromic_closure, lacunas} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/finite_word.html), sage.combinat.words.abstract_word Word_class.iterated_right_palindromic_closure (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/abstract_word.html)
formal: mathlib List.Palindrome, List.Palindrome.iff_reverse_eq (the notion) ; new (defect, maximal lengths, palindromic closure)
needs: words.word
test: defect(abca) = 1; not: every word has defect 0.
from: cap:combinatorics.enumeration-and-structures

### words.lyndon-words
kind: constructor
statement: For totally ordered A: nonempty words smaller than all proper rotations; unique non-increasing factorization; standard factorization and bracketing; enumeration by length and content; counts (1/n)Σμ(d)k^{n/d}; Lyndon ↔ necklace of primitive words.
as-functor: Functor on strictly monotone maps of alphabets.
why: total order: comparisons
origin: native
compute: Duval
engines: Sage: sage.combinat.words.lyndon_word {LyndonWord, LyndonWords, StandardBracketedLyndonWords, standard_bracketing} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/lyndon_word.html), sage.combinat.words.finite_word FiniteWord_class.{lyndon_factorization, standard_factorization, is_lyndon, minimal_conjugate} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/finite_word.html)
formal: new
needs: words.word 009.linear-order
test: 2 binary Lyndon words of length 3; not: aa is Lyndon.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.words.lyndon_word *

### words.morphisms
kind: constructor
statement: φ: A* → B* by images of letters; composition, incidence matrix (functor to matrices), injectivity (code test), primitive, uniform, erasing, class P, conjugates; dual maps, reversal, restriction; growth types.
as-functor: Category of free monoids; abelianization to N-matrices is a functor.
why: none
origin: native
compute: finite A
engines: Sage: sage.combinat.words.morphism WordMorphism (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/morphism.html), sage.combinat.words.morphism WordMorphism.{incidence_matrix, is_primitive, is_injective, image, is_uniform, conjugate, list_of_conjugates, growing_letters, letter_growth_types, dual_map}
formal: mathlib FreeMonoid.lift, FreeMonoid.map, InformationTheory.IsUniquelyDecodable (codes) ; new (incidence matrices and the classes of morphisms)
needs: words.word 012.free-monoid matrices-r.matrix
test: Thue-Morse 0 ↦ 01, 1 ↦ 10 is uniform and primitive; not: incidence matrix determines φ.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.words.morphism *

### words.fixed-points
kind: method
statement: φ^ω(a) for prolongable a; periodic points; purely morphic words, factor language of φ, letter frequency by the Perron vector, repetitivity, Rauzy fractal for Pisot φ (points of projection), E_1^* dual substitution on patches.
as-functor: Object (φ,a) ↦ infinite word; compatible with conjugation of morphisms.
why: finite alphabet for the matrix statements; primitive for unique frequencies
origin: native
compute: prefixes to given length
engines: Sage: sage.combinat.words.morphism WordMorphism.{fixed_point, fixed_points, periodic_points, language, is_repetitive, rauzy_fractal_points, pisot_eigenvector_right} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/morphism.html), sage.combinat.words.morphic WordDatatype_morphic (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/morphic.html), sage.combinat.e_one_star {E1Star, Patch, Face} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/e_one_star.html)
formal: new
needs: words.morphisms
test: Tribonacci frequencies are powers of 1/β; not: every infinite word is morphic.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.words.morphic * combinat.e_one_star *

### words.named-words
kind: constructor
statement: Thue-Morse, Fibonacci, characteristic and Christoffel words (Sturmian by slope), Kolakoski, Baum-Sweet, Chacon, fixed points, standard episturmian, palindromic defect examples, s-adic limits, random words.
as-functor: Sturmian: slope and intercept ↦ word.
why: none
origin: native
compute: prefixes
engines: Sage: sage.combinat.words.word_generators {WordGenerator, LowerChristoffelWord} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/word_generators.html), sage.combinat.words.word_generators WordGenerator.{ThueMorseWord, FibonacciWord, CharacteristicSturmianWord, KolakoskiWord, s_adic}
formal: new
needs: words.fixed-points continued-fractions.expansion
test: lower Christoffel words (for 0 < 1) are Lyndon; not: Thue-Morse contains no squares.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.words.word_generators *

### words.shuffles-and-subwords
kind: method
statement: Shuffle multiset u ⧢ v, overlapping shuffle, subword (scattered) test and count, longest common subword and factor, swap and permutation operations, inversions, standard permutation, RSK, charge.
as-functor: Shuffle: commutative associative product on multisets of words.
why: none
origin: native
compute: dynamic programming
engines: Sage: sage.combinat.words.shuffle_product {ShuffleProduct_w1w2, ShuffleProduct_shifted} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/shuffle_product.html), sage.combinat.words.finite_word FiniteWord_class.{shuffle, is_subword_of, number_of_subword_occurrences, longest_common_subword, standard_permutation, robinson_schensted} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/finite_word.html)
formal: new
needs: words.word
test: |u ⧢ v| = binom(|u|+|v|,|u|) with multiplicity; not: words in the shuffle are distinct always.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.words.shuffle_product *

### words.orders-on-words
kind: constructor
statement: Lexicographic, inverse lexicographic, and degree versions for totally ordered A; prefix, factor and subword (Higman) orders for any A.
as-functor: Functors on ordered alphabets; the subword order is a well partial order for finite A.
why: finite A for Higman's lemma (or well-ordered letters)
origin: native
compute: direct
engines: Sage: sage.combinat.words.finite_word FiniteWord_class.{lex_less, deg_lex_less, inv_lex_less, deg_inv_lex_less, deg_rev_lex_less, is_subword_of} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/finite_word.html)
formal: mathlib List.instLinearOrder, List.Shortlex, List.Shortlex.wf, Set.PartiallyWellOrderedOn.partiallyWellOrderedOn_sublistForall₂ (lexicographic and shortlex order, and the lemma of Higman) ; new (the inverse lexicographic versions)
needs: words.word 009.linear-order
test: b > aab lexicographically; not: lexicographic order on A* is well-founded for |A| ≥ 2.
from: cap:combinatorics.enumeration-and-structures

### words.paths
kind: functor
statement: Words over a finite set of steps in a module R^d as lattice paths: points, start and end, closed, simple, area (2-dimensional), bounding data, turning number, projections; standard grids (square, triangular, hexagonal, cube, Dyck).
as-functor: Free monoid → free category on the Cayley graph of the step group.
why: finite alphabet of steps for the standard grids; the map word to path is defined for every set of steps
origin: native
compute: direct
engines: Sage: sage.combinat.words.paths {WordPaths, WordPaths_all, WordPaths_square_grid, WordPaths_cube_grid} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/paths.html)
formal: new (Mathlib has only DyckWord, balanced words in two letters)
needs: words.morphisms 025.free
test: rrUUllDD on the square grid is closed of area 4; not: closed paths are simple.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.words.paths *

### words.smooth-and-delta
kind: method
statement: Run-length encoding Δ, inverse with chosen letters, derivates, smooth prefixes, finite differences and partial sums of integer words, swap increase or decrease; Burrows-Wheeler transform and inverse; Lempel-Ziv and Crochemore factorizations.
as-functor: Δ is natural for injective letter maps.
why: Burrows-Wheeler and factorization algorithms need finite words; Δ is defined for infinite words without a constant tail
origin: native
compute: linear time
engines: Sage: sage.combinat.words.finite_word FiniteWord_class.{delta, delta_inv, delta_derivate, is_smooth_prefix, BWT, crochemore_factorization} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/finite_word.html), sage.combinat.words.abstract_word Word_class.{finite_differences, partial_sums} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/words/abstract_word.html)
formal: new
needs: words.word
test: Δ(22112) = 221; not: BWT is injective on words (only on rotation classes with a mark).
from: cap:combinatorics.enumeration-and-structures
