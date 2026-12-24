# rooted-trees: Rooted trees
objects: Finite rooted trees: ordered (plane: inductively a list of trees) or unordered (a finite multiset of trees); labelled by a set L.
morphisms: Label maps and isomorphisms; for unordered trees, isomorphisms of rooted graphs.
kind: both-none
paired-with: plane trees choose an order of children
equality: Structural equality; unordered by canonical sorting.
forgets-to: graphs.graph
parallel-routes: none

### rooted-trees.rooted-tree
kind: constructor
statement: Node with a multiset of subtrees; number a(n): 1,1,2,4,9,20; normal form; grafting on root or at a vertex; enumeration; depth, tree factorial Π sizes of subtrees.
as-functor: Initial algebra of X ↦ L×Mult(X).
why: none
origin: native
compute: canonical sorting
engines: Sage: sage.combinat.rooted_tree {RootedTree, RootedTrees, LabelledRootedTree, number_of_rooted_trees} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rooted_tree.html), sage.combinat.rooted_tree RootedTree.{graft_list, graft_on_root, single_graft}, sage.combinat.abstract_tree AbstractTree.{depth, tree_factorial, number_of_nodes} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/abstract_tree.html)
formal: mathlib RootedTree
needs: 021.free-commutative-monoid
test: 4 trees on 4 nodes; not: 5 trees on 4 nodes.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rooted_tree *

### rooted-trees.ordered-tree
kind: constructor
statement: Node with a list of subtrees; C_{n-1} on n nodes; to binary trees (two ways), Dyck words, polyominoes; left-right symmetry; forgetful map to unordered.
as-functor: Initial algebra of X ↦ L×List(X); forget to rooted-trees.rooted-tree.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.ordered_tree {OrderedTree, OrderedTrees, LabelledOrderedTree} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ordered_tree.html), sage.combinat.ordered_tree OrderedTree.{to_binary_tree_left_branch, to_dyck_word, left_right_symmetry, to_poset, normalize}
formal: mathlib BinaryTree, DyckWord.equivTree, DyckWord.card_dyckWord_semilength_eq_catalan (binary trees and Dyck words), RootedTree (unordered, as an order) ; new for ordered trees and their bijections to these
needs: rooted-trees.rooted-tree
test: 5 plane trees on 4 nodes; not: forgetting is injective.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.ordered_tree *

### rooted-trees.traversals
kind: method
statement: Preorder, postorder, breadth-first, contour; paths, nodes at depth, subtrees, labels, hexacode encoding and decoding, digraph and poset of a tree.
as-functor: Natural in labels.
why: none
origin: native
compute: linear time
engines: Sage: sage.combinat.abstract_tree AbstractTree.{pre_order_traversal, post_order_traversal, breadth_first_order_traversal, contour_traversal, paths, subtrees, to_hexacode} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/abstract_tree.html), sage.combinat.abstract_tree from_hexacode
formal: mathlib BinaryTree.traverse (preorder of binary trees), RootedTree.subtrees (immediate subtrees) ; new for postorder, breadth-first, contour and encodings
needs: rooted-trees.ordered-tree
test: hexacode of a node with two leaves is 200; not: preorder labels determine the shape.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.abstract_tree *

### rooted-trees.labelled-counting
kind: method
statement: Cayley n^{n-2} trees, n^{n-1} rooted; Prüfer bijection; automorphism group order; linear extensions n!/tree factorial; Lagrange inversion.
as-functor: Species A = X·E(A).
why: none
origin: native
compute: direct
engines: Sage: sage.graphs.generators.trees TreeIterator (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/trees.html), sage.combinat.species.library SimpleGraphSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/library.html)
formal: new
needs: rooted-trees.rooted-tree species.recursive
test: 16 trees on 4 labelled points; not: 4 labelled rooted trees on 3 points (there are 9).
from: cap:combinatorics.enumeration-and-structures cap:graphs.remaining-algorithms
