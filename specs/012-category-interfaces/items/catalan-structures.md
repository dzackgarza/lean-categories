# catalan-structures: Lattice paths: Dyck paths, parking functions and related Catalan structures
objects: Finite sequences of steps N, E (or U, D) from (0,0) to (a,b) staying weakly above a chosen boundary path; Dyck words have boundary the diagonal; parking functions are Dyck paths with column-increasing labels.
morphisms: For fixed length: area order and Tamari order; concatenation.
kind: existence
paired-with: labelled paths
equality: Equality of words.
forgets-to: words.word
parallel-routes: none

### catalan-structures.dyck-path
kind: constructor
statement: From word, heights, area sequence, Catalan code, non-crossing partition, 312-avoiding permutation; complete and incomplete ones; count C_n; enumeration.
as-functor: The set of Dyck paths is the free monoid on prime paths.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.dyck_word {DyckWord, DyckWords, CompleteDyckWords} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/dyck_word.html), sage.combinat.dyck_word DyckWord.{heights, peaks, valleys, touch_points, to_area_sequence}, sage.combinat.dyck_word CompleteDyckWords.{from_area_sequence, from_Catalan_code, from_noncrossing_partition}
formal: mathlib DyckWord, DyckWord.semilength, DyckWord.card_dyckWord_semilength_eq_catalan (count C_n), DyckWord.equivTreesOfNumNodesEq (binary trees) ; new for heights, area sequence, Catalan code, non-crossing partitions, 312-avoiding permutations, incomplete words and the enumeration
needs: words.word
test: C_3 = 5; not: 0 1 with 0 = down first is a Dyck word.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.dyck_word *

### catalan-structures.statistics
kind: method
statement: Area, bounce path and bounce, dinv, major index, returns, tunnels, zeta map (area,dinv) ↦ (bounce,area); q,t-Catalan Σq^{area}t^{bounce} symmetric.
as-functor: Functions on the finite set D_n; zeta is a bijection.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.dyck_word DyckWord_complete.{area, bounce, dinv, area_dinv_to_bounce_area_map, bounce_path, major_index, tunnels} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/dyck_word.html), sage.combinat.q_analogues qt_catalan_number (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/q_analogues.html)
formal: new
needs: catalan-structures.dyck-path
test: n = 2: q+t; not: area = bounce for every path.
from: cap:combinatorics.enumeration-and-structures

### catalan-structures.bijections
kind: map
statement: To binary trees (two ways), ordered trees, noncrossing partitions, standard tableaux 2×n, 132/312/321-avoiding permutations, triangulations, non-decreasing parking functions, parallelogram polyominoes.
as-functor: Isomorphisms of the Catalan species restricted to linear orders; first-return decomposition is respected where stated.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.dyck_word DyckWord_complete.{to_ordered_tree, to_noncrossing_partition, to_312_avoiding_permutation, to_321_avoiding_permutation, to_triangulation, to_pair_of_standard_tableaux} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/dyck_word.html), sage.combinat.parallelogram_polyomino ParallelogramPolyomino.{to_dyck_word, to_binary_tree, to_ordered_tree} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/parallelogram_polyomino.html), sage.combinat.non_decreasing_parking_function NonDecreasingParkingFunction.to_dyck_word (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/non_decreasing_parking_function.html)
formal: mathlib DyckWord.equivTree
needs: catalan-structures.dyck-path binary-trees.binary-tree
test: C_n of each; not: the two maps to binary trees agree for n = 3.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.non_decreasing_parking_function *

### catalan-structures.nu-dyck
kind: constructor
statement: ν-Dyck paths: paths weakly above a given path ν with the same endpoints; ν-Tamari lattice (interval of a Tamari lattice), alt-ν variants, mutation.
as-functor: Function on the set of paths ν with values in lattices; reversing and transposing ν gives the dual lattice.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.nu_dyck_word {NuDyckWord, NuDyckWords} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/nu_dyck_word.html), sage.combinat.nu_tamari_lattice {NuTamariLattice, AltNuTamariLattice, delta_swap} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/nu_tamari_lattice.html)
formal: new
needs: catalan-structures.dyck-path binary-trees.tamari-lattice
test: ν = (NE)^n gives the Tamari lattice; not: count depends only on the endpoints.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.nu_dyck_word * combinat.nu_tamari_lattice *

### catalan-structures.parallelogram-polyominoes
kind: constructor
statement: Pairs of non-crossing paths with common endpoints only; area, bounce, widths, heights, k-directedness; count C_n for semi-perimeter n+1.
as-functor: Reflection and rotation act.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.parallelogram_polyomino {ParallelogramPolyomino, ParallelogramPolyominoes} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/parallelogram_polyomino.html), sage.combinat.parallelogram_polyomino ParallelogramPolyomino.{area, bounce, widths, heights, reflect, rotate}
formal: new
needs: catalan-structures.bijections
test: semi-perimeter 3: 2; not: every polyomino is parallelogram.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.parallelogram_polyomino *

### catalan-structures.parking-function
kind: constructor
statement: f: [n] → [n] with |f^{-1}[1..i]| ≥ i; (n+1)^{n-1}; labelled Dyck path, cars and parking permutation, lucky cars, jump, dinv, area; action of S_n; characteristic quasisymmetric function.
as-functor: S_n-set; species on finite sets with bijections.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.parking_functions {ParkingFunction, ParkingFunctions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/parking_functions.html), sage.combinat.parking_functions ParkingFunction.{area, dinv, cars_permutation, parking_permutation, lucky_cars, to_dyck_word, to_labelled_dyck_word, characteristic_quasisymmetric_function}
formal: new
needs: catalan-structures.dyck-path permutations.group-action
test: 16 for n = 3; not: (2,2) is one.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.parking_functions *

### catalan-structures.tamari-intervals
kind: constructor
statement: Pairs t ≤ t' in the Tamari lattice as interval-posets on [n]; count 2(4n+1)!/((n+1)!(3n+2)!); initial and final forests, complement, modern, new, exceptional; rise-contact involution; triangulations through blossoming trees.
as-functor: Intervals functor on Tamari lattices.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.interval_posets {TamariIntervalPoset, TamariIntervalPosets} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/interval_posets.html), sage.combinat.tamari_blossoming_tree TamariBlossomingTree (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tamari_blossoming_tree.html)
formal: new
needs: binary-trees.tamari-lattice 008.poset
test: 1, 3, 13, 68; not: every poset on [n] is an interval-poset.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.interval_posets * combinat.tamari_blossoming_tree *

### catalan-structures.area-order
kind: constructor
statement: D_n under inclusion of regions: distributive lattice; ranked by area. Rank function: number of full cells under the path, from 0 to n(n−1)/2; meet and join are intersection and union of regions.
as-functor: Order ideals of the root poset of type A_{n-1}.
why: none
origin: native
compute: direct
engines: none
formal: new
needs: catalan-structures.statistics based-root-systems.positive-roots
test: 5 elements, n = 3, pentagon-free; not: equals the Tamari order.
from: none
