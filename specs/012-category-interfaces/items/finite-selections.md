# finite-selections: Finite selections: subsets, multisets, tuples, necklaces
objects: For a set X (finite or enumerated) and k ∈ N: the sets of k-subsets, k-multisets, k-tuples, k-arrangements, subwords, orbits under cyclic groups, each with a chosen enumeration order when X is ordered.
morphisms: Maps X → Y: pushforward for tuples and multisets; injections for subsets and arrangements.
kind: chosen
paired-with: the bare functors X ↦ X^k, Sym^k X, binom(X,k)
equality: Equality of finite sets, multisets or sequences.
forgets-to: 001.powerset 001.product
parallel-routes: none

### finite-selections.k-subsets
kind: functor
statement: For a set X: binom(X,k)={A⊆X : |A|=k} and P_fin(X)=⊔_k binom(X,k), closed under ∪, ∩ and ∖. A linear order on a finite X gives the lexicographic listing of binom(X,k) with mutually inverse rank and unrank. For a family H⊆P_fin(X) closed under subsets (for instance the cliques of a symmetric relation), H is listed by extending A with elements above max A.
as-functor: binom(−,k) is a functor on injections, P_fin on all maps by direct image; the listing is natural for order isomorphisms.
why: injections: truth, [2]→[1] sends a 2-subset to a 1-subset; finite X for the rank and for binom(X,k)≅binom(X,|X|−k); closed under subsets: truth, pruning loses members otherwise
origin: derived 087.k-subsets 001.finite-subsets 046.k-subsets-traversal
compute: direct
engines: Sage: sage.combinat.subset {Subsets, Subsets_sk, powerset} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subset.html), sage.combinat.combination {Combinations, from_rank} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/combination.html), sage.combinat.subsets_hereditary subsets_with_hereditary_property (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subsets_hereditary.html), sage.combinat.subsets_pairwise PairwiseCompatibleSubsets (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subsets_pairwise.html); GAP: Combinations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd); Oscar: combinations (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/combinations.jl)
formal: mathlib Set.powersetCard, Set.powersetCard.map, Set.powersetCard.card, Finset.powersetCard ; new for the lexicographic listing with rank and unrank and for hereditary families
needs: 001.finite-subsets 087.k-subsets 046.k-subsets-traversal 046.enumeration
test: |binom([4],2)|=6, and {1,3} has rank 4 (counted from 0) among the 2-subsets of {0,1,2,3}; not: binom(−,2) is a functor on all maps by direct image.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.subset * combinat.combination * combinat.subsets_* *

### finite-selections.k-multisets
kind: functor
statement: Sym^k(X)=X^k/S_k, the multisets of size k on X, equivalently m:X→ℕ of finite support with Σm(x)=k; ⊔_k Sym^k(X) is the free commutative monoid on X. For a finite multiset m the submultisets are the n≤m, counted by size by Π_x(1+t+…+t^{m(x)}).
as-functor: Functor on all maps by pushforward.
why: the functor exists for every set X; enumeration of all values needs X finite
origin: native
compute: direct
engines: Sage: sage.combinat.subset {SubMultiset_s, SubMultiset_sk} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subset.html), sage.combinat.tuple UnorderedTuples (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tuple.html), sage.combinat.combination Combinations_mset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/combination.html); GAP: UnorderedTuples (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd); Oscar: multicombinations (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/multicombinations.jl)
formal: mathlib Sym
needs: 021.free-commutative-monoid
test: |Sym^k([n])|=binom(n+k−1,k) for n≥1; not: Sym² of 2 points has 4 elements.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.tuple *

### finite-selections.k-tuples-and-arrangements
kind: functor
statement: X^k, injective tuples, arrangements of a multiset, derangements of a multiset; Cartesian product iteration in product order for finite and infinite factors.
as-functor: Tuples: functor; arrangements: injections.
why: the functor exists for every set X; enumeration in product order works for countable X
origin: native
compute: direct
engines: Sage: sage.combinat.tuple Tuples (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tuple.html), sage.combinat.cartesian_product CartesianProduct_iters (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cartesian_product.html), sage.combinat.permutation Arrangements (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html), sage.combinat.combinat {tuples, unordered_tuples, number_of_tuples} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/combinat.html); GAP: Tuples (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd), Arrangements, NrArrangements
formal: mathlib Function.Embedding, Fintype.card_embedding_eq, Fintype.piFinset, derangements (of a set) ; new for arrangements and derangements of a multiset and the iteration order
needs: 001.product 046.product-traversal
test: n(n-1)…(n-k+1); not: all tuples of an infinite set are reached by naive nested loops.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.cartesian_product *

### finite-selections.subwords
kind: method
statement: Subsequences of a sequence indexed by k-subsets of positions; smallest positions of an embedding; counted with or without multiplicity.
as-functor: Functor on words over fixed alphabets with position embeddings.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.subword {Subwords, smallest_positions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subword.html)
formal: mathlib List.Sublist, List.sublist_iff_exists_fin_orderEmbedding_get_eq, List.sublistsLen ; new for smallest positions and counts without multiplicity
needs: words.word
test: ab occurs in abab at 3 pairs of positions; not: distinct position sets give distinct words.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.subword *

### finite-selections.necklaces
kind: constructor
statement: For n≥1: orbits of ℤ/n on words of length n over X (all, or of given content), by minimal (Lyndon power) representatives; bracelets under dihedral group; for |X|=k there are (1/n)Σ_{d|n}φ(d)k^{n/d} necklaces.
as-functor: Orbit functor on X^n.
why: finite alphabet for counting
origin: native
compute: Sawada's algorithm
engines: Sage: sage.combinat.necklace Necklaces (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/necklace.html)
formal: mathlib Cycle (words up to rotation) ; new for representatives, bracelets and the count
needs: words.lyndon-words
test: binary necklaces of length 4: 6; not: 16/4 = 4.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.necklace *

### finite-selections.cyclic-sieving
kind: decision
statement: (X,C,P(q)): |X^{c^i}| = P(ζ^i) for all i, C=⟨c⟩ cyclic of order n acting on finite X, ζ a primitive n-th root of unity; unique P modulo q^n-1; orbit decomposition.
as-functor: Invariant of the C-set.
why: finite cyclic action
origin: native
compute: direct
engines: Sage: sage.combinat.cyclic_sieving_phenomenon {CyclicSievingPolynomial, CyclicSievingCheck, orbit_decomposition} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cyclic_sieving_phenomenon.html)
formal: new
needs: permutations.group-action
test: k-subsets of Z/n with the Gaussian binomial; not: P(1) can differ from |X|.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.cyclic_sieving_phenomenon *

### finite-selections.gray-codes
kind: constructor
statement: An order of a finite set of tuples or of k-subsets in which consecutive elements differ by one elementary move: one entry of a tuple changes, or one element of a k-subset is exchanged. Binary reflected code: G_0=(ε), G_{n+1}=0G_n followed by 1·reverse(G_n); position k, counted from 0, is k xor ⌊k/2⌋ written with n digits. A product X×Y runs through Y forwards and backwards in turn. For k-subsets of {1,…,n}: revolving-door order R(n,k)=R(n−1,k) followed by reverse(R(n−1,k−1)) with n adjoined, with R(n,0)=(∅) and R(n,n)=({1,…,n}).
as-functor: Hamiltonian paths in the move graph; enumeration structure.
why: finite factors: a product X×Y with Y=ℕ has no last element of Y from which the order can go back.
origin: native
compute: the next element from the present one with constant work on average; the binary code also by position
engines: Sage: sage.combinat.gray_codes {product, combinations} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/gray_codes.html)
formal: new
needs: finite-selections.k-subsets finite-selections.k-tuples-and-arrangements
test: G_2=00,01,11,10 and R(4,2)=12,23,13,34,24,14; not: lexicographic order is a Gray code.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.gray_codes *

### finite-selections.de-bruijn-sequences
kind: constructor
statement: For n,k≥1: cyclic words of length k^n over k letters containing each word of length n once, that is Eulerian circuits of the de Bruijn graph on words of length n−1; count (k!)^{k^{n-1}}/k^n; test.
as-functor: Eulerian circuits functor on alphabets bijections.
why: none
origin: native
compute: greedy
engines: Sage: sage.combinat.debruijn_sequence {debruijn_sequence, is_debruijn_sequence, DeBruijnSequences} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/debruijn_sequence.html)
formal: new
needs: graphs.eulerian
test: k = 2, n = 2: one; not: k = 2, n = 3 has one (it has 2).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.debruijn_sequence *

### finite-selections.backtracking
kind: constructor
statement: Enumerate a set presented as the nodes of a rooted forest with children function, or as solutions with partial-solution pruning; closure under successor functions (transitive ideal); rank and unrank by lists.
as-functor: Functor from presentations by trees to enumerated sets.
why: finite branching for termination by levels; unique parent for no repetition
origin: native
compute: search
engines: Sage: sage.combinat.backtrack {GenericBacktracker, PositiveIntegerSemigroup} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/backtrack.html), sage.combinat.tools transitive_ideal (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tools.html), sage.combinat.ranker {from_list, rank_from_list, unrank_from_list, on_fly} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ranker.html)
formal: new
needs: 046.enumeration
test: binary words by appending letters; not: every graph search visits nodes once without a visited set.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.backtrack * combinat.tools * combinat.ranker * combinat.misc * combinat.positive_integer_semigroup_test *
