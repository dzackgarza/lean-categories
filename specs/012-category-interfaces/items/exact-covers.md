# exact-covers: Exact cover problems and tilings
objects: Pairs (X,𝓢) with 𝓢 a family of subsets of a set X, given as a 0-1 incidence; tiling problems: a region in a lattice, a set of tiles and a group of allowed placements.
morphisms: Bijections of X and of the index set of 𝓢 compatible with membership.
kind: chosen
paired-with: the incidence structure alone, incidence-structures.incidence-structure
equality: Equality of families; solutions are sets of indices.
forgets-to: none
parallel-routes: none

### exact-covers.exact-cover
kind: decision
statement: Subfamilies of 𝓢 partitioning X: existence, one solution, all solutions, number of solutions; restriction to solutions containing given sets and splitting on a point.
as-functor: Solutions form a presheaf on the groupoid of problems.
why: finite families for exhaustive enumeration
origin: native
compute: Algorithm X with dancing links, reduction to integer programming or SAT
engines: Sage: sage.combinat.dlx {DLXMatrix, OneExactCover, AllExactCovers} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/dlx.html), sage.combinat.matrices.dancing_links dlx_solver (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/matrices/dancing_links.html), sage.combinat.matrices.dancing_links dancing_linksWrapper.{one_solution, all_solutions, number_of_solutions, restrict, split}, sage.combinat.matrices.dlxcpp {DLXCPP, OneExactCover, AllExactCovers} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/matrices/dlxcpp.html)
formal: mathlib Setoid.IsPartition (the condition on one solution, members nonempty) ; new for the problem, search and counting
needs: 001.powerset
test: {{1,2},{3},{2,3}} on {1,2,3} has the unique solution {{1,2},{3}}; not: a cover of X by members of 𝓢 always contains an exact cover.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.dlx * combinat.matrices.dancing_links * combinat.matrices.dlxcpp *

### exact-covers.polyomino
kind: constructor
statement: Finite subsets of Z^d up to translation, with isometric copies under the hyperoctahedral group or its rotation subgroup, canonical translate, neighbours, connectedness by facets, copies inside a box.
as-functor: Set functor with action of Z^d ⋊ B_d.
why: finite subsets, by definition of polyomino
origin: native
compute: orbits of a finite group
engines: Sage: sage.combinat.tiling Polyomino (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tiling.html), sage.combinat.tiling Polyomino.{canonical, isometric_copies, translated_copies, neighbor_edges, bounding_box}
formal: new ; mathlib DiscreteTiling.Prototile, DiscreteTiling.PlacedTile (a subset with symmetry subgroup and its images under a group G acting on X)
needs: 001.map
test: the L-tromino has 4 rotated copies in the plane; not: a free tile and its reflection are always equal up to rotation.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.tiling *

### exact-covers.tilings
kind: decision
statement: Partitions of a box or region into copies of given polyominoes, each used once or with repetition; number, enumeration; surrounding and parity obstructions; reduction to exact cover with rows the placements.
as-functor: Natural bijection between tilings and exact covers.
why: finite region for enumeration; tiling the whole plane by a given finite tile set is undecidable
origin: native
compute: exact cover solver
engines: Sage: sage.combinat.tiling TilingSolver (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tiling.html), sage.combinat.tiling TilingSolver.{is_suitable, number_of_solutions, solve, rows}
formal: new ; mathlib DiscreteTiling.Protoset, DiscreteTiling.PlacedTile (tiles and placements, without the notion of a tiling)
needs: exact-covers.exact-cover exact-covers.polyomino
test: a 2×3 box has 3 domino tilings; not: a board with an even number of unit squares always has a domino tiling.
from: cap:combinatorics.enumeration-and-structures

### exact-covers.puzzles
kind: method
statement: Sudoku completions as exact covers with four constraint families (cell, row-symbol, column-symbol, block-symbol), the Quantumino and similar packings, hexads of the Steiner system S(5,6,12) (supports of the extended ternary Golay code) by the MINIMOG.
as-functor: Instances; the set of completions is functorial for symmetries of the board.
why: finite boards
origin: native
compute: exact cover or backtracking
engines: Sage: sage.games.sudoku {Sudoku, sudoku} (https://github.com/sagemath/sage/tree/10.9/src/sage/games), sage.games.quantumino {QuantuminoSolver, QuantuminoState}, sage.games.hexad Minimog
formal: new
needs: exact-covers.exact-cover latin-squares.completion
test: a completed Sudoku of order 9 is a Latin square; not: every Latin square of order 9 is a Sudoku solution.
from: cap:recon-games.documented-source-families; Sage names of the same operation: games.* *
